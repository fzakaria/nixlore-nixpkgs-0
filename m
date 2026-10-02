From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apacheHttpd: 2.4.68 -> 2.4.69
Date: Fri, 02 Oct 2026 00:20:18 +0000
Message-ID: <569246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569246
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed 20 cves, among other things. full changelog: https://downloads.apache.org/httpd/CHANGES_2.4.69

> - CVE-2026-93546: mod_dav_fs namespace overflow
> - CVE-2026-79768: mod_userdir information disclosure
> - CVE-2026-73637: mod_auth_digest DoS attack
> - CVE-2026-73636: mod_auth_digest one-time-nonce replay attack
> - CVE-2026-63718: mod_proxy_uwsgi Transfer-Encoding response smuggling
> - CVE-2026-63686: mod_xml2enc crash on charset conversion failure
> - CVE-2026-63292: mod_vhost_alias stack overflow
> - CVE-2026-63045: mod_proxy_ftp PASV address handling
> - CVE-2026-59797: mod_ssl SSLRequire allows .htaccess ap_expr file-function
> - CVE-2026-59685: Out-of-Bounds Write in  ap_directory_walk() Canonical-Name Rewrite on CASE_BLIND_FILESYSTEM
> - CVE-2026-58415: mod_dav_fs property database read access
> - CVE-2026-57941: mod_http2 use-after-free / wild write via shared session->bbtmp re-entrancy
> - CVE-2026-56449: mod_proxy_html: crash in dump_content
> - CVE-2026-56154: mod_rewrite use-after-free via %{LA-U:HTTP:...}
> - CVE-2026-56153: mod_charset_lite: Heap overflow in finish_partial_char
> - CVE-2026-48005: mod_auth_digest reauthentication attack
> - CVE-2026-47360: mod_session: Session cookie not removed during internal redirect
> - CVE-2026-46729: mod_heartmonitor denial of service
> - CVE-2026-42528: mod_dav shared lock overflow
> - CVE-2026-42356: limited RCE for some internal redirects to non-CGI files in CGI directories

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package apacheHttpd`
Commit: `9a7bacd455f80527ab384a183d0b5e4a37f5f129`

---
### `x86_64-linux`

  ✅ 1 package built:

- apacheHttpd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569246
base-commit: 392c8ea5f2bc2367f6b52def20e8f34551a21893
