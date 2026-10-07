From: "xu-cheng" <xu-cheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update Ruby Packages
Date: Wed, 07 Oct 2026 22:40:53 +0000
Message-ID: <571527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571527
X-GitHub-Login: xu-cheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #568415 by running `maintainers/scripts/update-ruby-packages` to update ruby packages.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

#### Nixpkgs Ruby packages update report

**Specified gems changed:**

| Name | old | new |
| --- | --- | --- |
| addressable | `2.8.7` | `2.9.0` |
| ansi | `1.5.0` | `1.6.0` |
| atk | `4.3.3` | `4.3.9` |
| byebug | `12.0.0` | `13.0.0` |
| cairo | `1.18.4` | `1.18.5` |
| cairo-gobject | `4.3.3` | `4.3.9` |
| cf-uaac | `4.28.0` | `5.1.0` |
| cocoapods | `1.16.2` | `1.17.0` |
| cocoapods-whitelist | `0.6.0` | `0.6.2` |
| curb | `1.2.2` | `1.4.0` |
| curses | `1.5.3` | `1.7.0` |
| dip | `8.2.5` | `8.4.0` |
| domain_name | `0.6.20240107` | `0.6.20260921` |
| excon | `1.3.1` | `1.7.2` |
| faraday | `2.14.1` | `2.14.4` |
| ffi | `1.17.2` | `1.17.4` |
| fog-dnsimple | `2.1.0` | `3.0.0` |
| gdk_pixbuf2 | `4.3.3` | `4.3.9` |
| gettext | `3.5.1` | `3.5.2` |
| gio2 | `4.3.3` | `4.3.9` |
| git | `4.0.6` | `5.6.0` |
| gitlab-markup | `2.0.0` | `2.1.0` |
| glib2 | `4.3.6` | `4.3.9` |
| gpgme | `2.0.25` | `2.0.26` |
| gtk3 | `4.3.3` | `4.3.9` |
| hashie | `5.0.0` | `5.1.0` |
| hitimes | `3.1.0` | `3.2.0` |
| http-cookie | `1.1.0` | `1.1.6` |
| iconv | `1.1.0` | `1.1.1` |
| jbuilder | `2.14.1` | `2.15.1` |
| jekyll-webmention_io | `4.1.0` | `4.2.0` |
| jwt | `3.1.2` | `3.3.0` |
| kramdown-rfc2629 | `1.7.29` | `1.7.43` |
| libxml-ruby | `5.0.5` | `6.0.0` |
| mail | `2.9.0` | `2.9.1` |
| mini_magick | `5.3.1` | `5.4.0` |
| msgpack | `1.8.0` | `1.8.5` |
| net-ssh | `7.3.0` | `7.3.6` |
| pandocomatic | `2.1.0` | `2.2.1` |
| pango | `4.3.3` | `4.3.9` |
| pg | `1.6.2` | `1.7.0` |
| pry | `0.15.2` | `0.16.0` |
| pry-byebug | `3.11.0` | `3.12.0` |
| pry-doc | `1.6.0` | `1.7.0` |
| rails | `7.2.3` | `7.2.3.2` |
| re2 | `2.21.0` | `2.28.0` |
| redis | `5.4.1` | `6.0.0` |
| rmagick | `6.1.4` | `7.1.7` |
| rubocop | `1.80.2` | `1.91.0` |
| rubocop-performance | `1.25.0` | `1.26.1` |
| ruby-lsp | `0.26.3` | `0.26.11` |
| ruby-vips | `2.2.5` | `2.3.0` |
| rugged | `1.9.0` | `1.9.6` |
| seccomp-tools | `1.6.1` | `1.7.1` |
| semian | `0.26.6` | `0.28.4` |
| sequel | `5.98.0` | `5.109.0` |
| sequel_pg | `1.17.2` | `1.20.0` |
| solargraph | `0.57.0` | `0.59.2` |
| simplecov | `0.22.0` | `1.3.2` |
| snappy | `0.4.0` | `0.5.1` |
| snmp | `1.3.3` | `1.3.4` |
| sqlite3 | `2.8.0` | `2.9.6` |
| standard | `1.51.1` | `1.57.0` |
| thrift | `0.22.0` | `0.25.0` |
| tilt | `2.6.1` | `2.9.0` |
| tiny_tds | `3.3.0` | `3.4.0` |

**Gems added or removed:**

| Name | old | new |
| --- | --- | --- |
| RedCloth | *N/A* | `4.3.4` |
| certified | `1.0.0` | *N/A* |
| cookiejar | `0.3.4` | *N/A* |
| creole | *N/A* | `0.5.0` |
| debug | `1.11.1` | *N/A* |
| dnsimple | *N/A* | `13.1.0` |
| docile | `1.4.1` | *N/A* |
| em-http-request | `1.1.7` | *N/A* |
| em-socksify | `0.3.3` | *N/A* |
| escape | `0.0.4` | *N/A* |
| expression_parser | *N/A* | `0.9.0` |
| fog-json | `1.2.0` | *N/A* |
| http-form_data | `2.3.0` | *N/A* |
| httparty | *N/A* | `0.24.3` |
| llhttp | *N/A* | `0.6.2` |
| llhttp-ffi | `0.5.1` | *N/A* |
| multi_xml | *N/A* | `0.9.1` |
| nkf | *N/A* | `0.3.0` |
| nokogiri-html-ext | *N/A* | `1.7.0` |
| open3 | *N/A* | `0.2.1` |
| org-ruby | *N/A* | `0.9.12` |
| os | `1.1.4` | *N/A* |
| rinku | *N/A* | `2.0.6` |
| ruby2_keywords | `0.0.5` | *N/A* |
| ruby_parser | `3.21.1` | *N/A* |
| rubypants | *N/A* | `0.7.1` |
| simplecov-html | `0.13.2` | *N/A* |
| simplecov_json_formatter | `0.1.4` | *N/A* |
| wikicloth | *N/A* | `0.8.1` |

**(Non-specified gem changes)**
| Name | old | new |
| --- | --- | --- |
| actioncable | `7.2.3` | `7.2.3.2` |
| actionmailbox | `7.2.3` | `7.2.3.2` |
| actionmailer | `7.2.3` | `7.2.3.2` |
| actionpack | `7.2.3` | `7.2.3.2` |
| actiontext | `7.2.3` | `7.2.3.2` |
| actionview | `7.2.3` | `7.2.3.2` |
| activejob | `7.2.3` | `7.2.3.2` |
| activemodel | `7.2.3` | `7.2.3.2` |
| activerecord | `7.2.3` | `7.2.3.2` |
| activestorage | `7.2.3` | `7.2.3.2` |
| activesupport | `7.2.3` | `7.2.3.2` |
| cf-uaa-lib | `4.0.9` | `4.0.11` |
| cgi | `0.5.0` | `0.5.2` |
| clamp | `1.3.3` | `1.5.2` |
| cocoapods-core | `1.16.2` | `1.17.0` |
| connection_pool | `2.5.4` | `3.0.2` |
| crass | `1.0.6` | `1.0.7` |
| csv | `3.3.5` | `3.3.6` |
| date | `3.5.0` | `3.5.1` |
| dnsruby | `1.73.1` | `1.74.0` |
| dotenv | `3.1.8` | `3.2.0` |
| erb | `6.0.0` | `6.0.7` |
| execjs | `2.10.0` | `2.10.2` |
| faraday-net_http | `3.4.2` | `3.4.4` |
| ffi-compiler | `1.3.2` | `1.4.2` |
| forwardable | `1.3.3` | `1.4.0` |
| gdk3 | `4.3.3` | `4.3.9` |
| globalid | `1.3.0` | `1.4.0` |
| gobject-introspection | `4.3.3` | `4.3.9` |
| haml | `7.0.2` | `7.5.1` |
| http | `5.3.1` | `6.0.4` |
| http_parser.rb | `0.8.0` | `0.8.1` |
| i18n | `1.14.7` | `1.15.2` |
| indieweb-endpoints | `8.0.0` | `10.1.0` |
| io-console | `0.8.1` | `0.9.4` |
| irb | `1.15.3` | `1.18.0` |
| jaro_winkler | `1.6.1` | `1.7.0` |
| json | `2.16.0` | `2.21.2` |
| jsonpath | `1.0.7` | `1.1.5` |
| language_server-protocol | `3.17.0.5` | `3.17.0.6` |
| link-header-parser | `5.1.1` | `7.0.1` |
| listen | `3.9.0` | `3.10.1` |
| locale | `2.1.4` | `2.1.5` |
| marcel | `1.1.0` | `1.2.1` |
| mime-types-data | `3.2025.0924` | `3.2026.1006` |
| minitest | `5.26.1` | `5.27.0` |
| multi_json | `1.17.0` | `1.21.2` |
| mustermann | `3.0.4` | `3.1.1` |
| net-http | `0.8.0` | `0.9.1` |
| net-http-persistent | `4.0.6` | `4.0.8` |
| net-imap | `0.6.6` | `0.6.7` |
| net-protocol | `0.2.2` | `0.4.0` |
| net-smtp | `0.5.1` | `0.5.2` |
| openssl | `3.3.2` | `4.0.2` |
| parallel | `1.27.0` | `2.3.0` |
| parser | `3.3.10.0` | `3.3.12.0` |
| pkg-config | `1.6.4` | `1.6.5` |
| pp | `0.6.3` | `0.6.4` |
| prism | `1.6.0` | `1.9.0` |
| process_executer | `4.0.0` | `4.1.1` |
| psych | `5.2.6` | `5.5.0` |
| rack | `3.2.4` | `3.2.7` |
| rack-session | `2.1.1` | `2.1.2` |
| rackup | `2.2.1` | `2.3.1` |
| rails-html-sanitizer | `1.6.2` | `1.7.1` |
| railties | `7.2.3` | `7.2.3.2` |
| rake | `13.3.1` | `13.4.2` |
| rbs | `3.9.5` | `4.2.0` |
| rchardet | `1.10.0` | `1.10.2` |
| rdoc | `6.15.1` | `6.17.0` |
| red-colors | `0.4.0` | `0.5.0` |
| redis-client | `0.26.1` | `0.30.1` |
| redis-store | `1.11.0` | `1.12.0` |
| regexp_parser | `2.11.3` | `2.13.1` |
| reline | `0.6.3` | `0.7.0` |
| reverse_markdown | `3.0.0` | `3.0.2` |
| rspec-mocks | `3.13.7` | `3.13.8` |
| rspec-support | `3.13.6` | `3.13.7` |
| rubocop-ast | `1.48.0` | `1.50.0` |
| ruby-macho | `2.5.1` | `4.1.0` |
| ruby2ruby | `2.5.2` | `2.6.2` |
| sexp_processor | `4.17.4` | `4.17.6` |
| standard-performance | `1.8.0` | `1.9.0` |
| stringio | `3.1.8` | `3.2.0` |
| temple | `0.10.4` | `0.10.7` |
| thor | `1.4.0` | `1.5.0` |
| timeout | `0.4.4` | `0.6.1` |
| unicode-blocks | `1.11.0` | `1.12.0` |
| unicode-display_width | `3.2.0` | `3.3.0` |
| unicode-emoji | `4.1.0` | `4.3.0` |
| unicode-name | `1.14.0` | `1.15.1` |
| unicode-scripts | `1.12.0` | `1.13.0` |
| unicode-types | `1.11.0` | `1.12.0` |
| webmention | `7.0.0` | `9.1.0` |
| webrick | `1.9.1` | `1.9.2` |
| websocket-driver | `0.8.0` | `0.8.2` |
| xcodeproj | `1.27.0` | `1.28.1` |
| yard | `0.9.37` | `0.9.45` |
| zeitwerk | `2.7.3` | `2.8.3` |

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571527
base-commit: 68d2ea07238d9b4cebdcccf2f8bba990205c4c8b
