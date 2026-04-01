From: "laurentS" <laurentS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubyPackages.transformers-rb: init at 0.1.7
Date: Wed, 01 Apr 2026 19:29:34 +0000
Message-ID: <505779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505779
X-GitHub-Login: laurentS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the [transformers-rb](https://github.com/ankane/transformers-ruby) ruby gem which allows easy use of transformers from Ruby. It's the equivalent of [python314Packages.transformers](https://search.nixos.org/packages?channel=unstable&query=transformers&show=python314Packages.transformers) in python.

This is my first PR on ruby gems here, and I think I'm in a bit of a gray area with respect to what can and cannot be done to package them, so I'd be grateful for feedback.

In particular:
- I updated previously packaged gems as part of this PR, which maybe is too many moving parts for an easy review.
- I had to pin a few other (new) gems to get the compiled parts to build. I assumed it wouldn't make much sense to open a separate PR for each gem, but let me know if it's preferred.
- for the `numo-narray` gem, I had to use the unreleased git version from the `master` branch. There has been no release of it for almost a year, and applying all the changes since then as nix patches felt like a waste of time.

#### Nixpkgs Ruby packages update report

**Specified gems changed:**

| Name | old | new |
| --- | --- | --- |
| addressable | `2.8.7` | `2.8.9` |
| ansi | `1.5.0` | `1.6.0` |
| atk | `4.3.3` | `4.3.5` |
| byebug | `12.0.0` | `13.0.0` |
| cairo-gobject | `4.3.3` | `4.3.5` |
| cf-uaac | `4.28.0` | `4.30.0` |
| cocoapods-whitelist | `0.6.0` | `0.6.1` |
| concurrent-ruby | `1.3.5` | `1.3.6` |
| curses | `1.5.3` | `1.6.0` |
| excon | `1.3.1` | `1.4.2` |
| ffi | `1.17.2` | `1.17.4` |
| gdk_pixbuf2 | `4.3.3` | `4.3.5` |
| gettext | `3.5.1` | `3.5.2` |
| gio2 | `4.3.3` | `4.3.5` |
| git | `4.0.6` | `4.3.2` |
| glib2 | `4.3.3` | `4.3.5` |
| gpgme | `2.0.25` | `2.0.26` |
| gtk3 | `4.3.3` | `4.3.5` |
| hashie | `5.0.0` | `5.1.0` |
| iconv | `1.1.0` | `1.1.1` |
| kramdown-rfc2629 | `1.7.29` | `1.7.35` |
| net-ssh | `7.3.0` | `7.3.2` |
| nokogiri | `1.18.10` | `1.19.2` |
| numo-narray | *N/A* | `0.9.2.1` |
| pandocomatic | `2.1.0` | `2.2.0` |
| pango | `4.3.3` | `4.3.5` |
| pg | `1.6.2` | `1.6.3` |
| pry | `0.15.2` | `0.16.0` |
| pry-byebug | `3.11.0` | `3.12.0` |
| pry-doc | `1.6.0` | `1.7.0` |                                                                                                                                                                                                                                                                                                                                                                                            19:58 [4/23086]
| puma | `7.1.0` | `7.2.0` |
| rails | `7.2.3` | `7.2.3.1` |
| re2 | `2.21.0` | `2.25.0` |
| rice | *N/A* | `4.7.1` |
| rmagick | `6.1.4` | `6.2.0` |
| rubocop | `1.80.2` | `1.84.2` |
| rubocop-performance | `1.25.0` | `1.26.1` |
| ruby-lsp | `0.26.3` | `0.26.9` |
| ruby-vips | `2.2.5` | `2.3.0` |
| seccomp-tools | `1.6.1` | `1.6.2` |
| semian | `0.26.6` | `0.28.1` |
| sequel | `5.98.0` | `5.103.0` |
| sequel_pg | `1.17.2` | `1.19.0` |
| solargraph | `0.57.0` | `0.58.3` |
| snappy | `0.4.0` | `0.5.1` |
| snmp | `1.3.3` | `1.3.4` |
| sqlite3 | `2.8.0` | `2.9.2` |
| standard | `1.51.1` | `1.54.0` |
| tilt | `2.6.1` | `2.7.0` |
| torch-rb | *N/A* | `0.22.2` |
| transformers-rb | *N/A* | `0.1.7` |

**Gems added or removed:**

| Name | old | new |
| --- | --- | --- |
| certified | `1.0.0` | *N/A* |
| numo-narray | *N/A* | `0.9.2.1` |
| open3 | *N/A* | `0.2.1` |
| rake-compiler-dock | *N/A* | `1.11.0` |
| rb_sys | *N/A* | `0.9.125` |
| rice | *N/A* | `4.7.1` |
| ruby_parser | `3.21.1` | *N/A* |
| safetensors | *N/A* | `0.2.2` |
| tokenizers | *N/A* | `0.6.3` |
| torch-rb | *N/A* | `0.22.2` |
| transformers-rb | *N/A* | `0.1.7` |

**(Non-specified gem changes)**
| Name | old | new |
| --- | --- | --- |
| actioncable | `7.2.3` | `7.2.3.1` |
| actionmailbox | `7.2.3` | `7.2.3.1` |
| actionmailer | `7.2.3` | `7.2.3.1` |
| actionpack | `7.2.3` | `7.2.3.1` |
| actiontext | `7.2.3` | `7.2.3.1` |
| actionview | `7.2.3` | `7.2.3.1` |
| activejob | `7.2.3` | `7.2.3.1` |
| activemodel | `7.2.3` | `7.2.3.1` |
| activerecord | `7.2.3` | `7.2.3.1` |
| activestorage | `7.2.3` | `7.2.3.1` |
| activesupport | `7.2.3` | `7.2.3.1` |
| cgi | `0.5.0` | `0.5.1` |
| clamp | `1.3.3` | `1.5.2` |
| connection_pool | `2.5.4` | `3.0.2` |
| date | `3.5.0` | `3.5.1` |
| dotenv | `3.1.8` | `3.2.0` |
| erb | `6.0.0` | `6.0.2` |
| forwardable | `1.3.3` | `1.4.0` |
| gdk3 | `4.3.3` | `4.3.5` |
| gobject-introspection | `4.3.3` | `4.3.5` |
| haml | `7.0.2` | `7.2.0` |
| http_parser.rb | `0.8.0` | `0.8.1` |
| i18n | `1.14.7` | `1.14.8` |
| io-console | `0.8.1` | `0.8.2` |
| irb | `1.15.3` | `1.17.0` |
| jaro_winkler | `1.6.1` | `1.7.0` |
| json | `2.16.0` | `2.19.3` |
| listen | `3.9.0` | `3.10.0` |
| locale | `2.1.4` | `2.1.5` |
| loofah | `2.24.1` | `2.25.1` |
| mime-types-data | `3.2025.0924` | `3.2026.0331` |
| minitest | `5.26.1` | `5.27.0` |
| multi_json | `1.17.0` | `1.19.1` |
| net-http | `0.8.0` | `0.9.1` |
| net-http-persistent | `4.0.6` | `4.0.8` |
| net-imap | `0.5.12` | `0.6.3` |
| parser | `3.3.10.0` | `3.3.11.1` |
| pkg-config | `1.6.4` | `1.6.5` |
| prism | `1.6.0` | `1.9.0` |
| process_executer | `4.0.0` | `4.0.2` |
| psych | `5.2.6` | `5.3.1` |
| rack | `3.2.4` | `3.2.6` |
| rackup | `2.2.1` | `2.3.1` |
| rails-html-sanitizer | `1.6.2` | `1.7.0` |
| railties | `7.2.3` | `7.2.3.1` |
| rbs | `3.9.5` | `3.10.4` |
| rdoc | `6.15.1` | `7.2.0` |
| redis-client | `0.26.1` | `0.28.0` |
| reverse_markdown | `3.0.0` | `3.0.2` |
| rspec-mocks | `3.13.7` | `3.13.8` |
| rspec-support | `3.13.6` | `3.13.7` |
| rubocop-ast | `1.48.0` | `1.49.1` |
| ruby2ruby | `2.5.2` | `2.6.1` |
| sexp_processor | `4.17.4` | `4.17.5` |
| standard-performance | `1.8.0` | `1.9.0` |
| stringio | `3.1.8` | `3.2.0` |
| thor | `1.4.0` | `1.5.0` |
| timeout | `0.4.4` | `0.6.1` |
| unicode-emoji | `4.1.0` | `4.2.0` |
| webrick | `1.9.1` | `1.9.2` |
| yard | `0.9.37` | `0.9.38` |
| zeitwerk | `2.7.3` | `2.7.5` |

## Things done

As per the [docs](https://nixos.org/manual/nixpkgs/stable/#adding-a-gem-to-the-default-gemset), I've tested the build with `NIX_PATH=nixpkgs=$PWD nix-shell -p "ruby.withPackages (ps: with ps; [ transformers-rb ])"`

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505779
base-commit: bf06a3cad8831ab2aa8554122ffa6b3e25006b8b
