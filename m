From: "xfzv" <xfzv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: keepassxc
Date: Fri, 06 Nov 2026 13:18:23 +0000
Message-ID: <584008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584008
X-GitHub-Login: xfzv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

- With NixOS 26.05, update to https://github.com/NixOS/nixpkgs/commit/c56a87d8e41ce69bd2af57eb35dcc117a9dfca33, which contains https://github.com/NixOS/nixpkgs/pull/581250
- Use `withKeePassDocs = false;`
- Rebuild the system
- KeePassXC compiles but the install phase fails with this error:

```
keepassxc> mv: cannot stat '/nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/docs/': No such file or directory
```

No issue without `withKeePassDocs = false;`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[ 98%] Built target testguifdosecrets
/nix/store/hc49zakwkkyp9zlyl80b71jhxkpn4hsx-bash-5.3p9/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
[100%] Built target testguiattachments
/nix/store/hc49zakwkkyp9zlyl80b71jhxkpn4hsx-bash-5.3p9/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
/nix/store/hc49zakwkkyp9zlyl80b71jhxkpn4hsx-bash-5.3p9/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
/nix/store/hc49zakwkkyp9zlyl80b71jhxkpn4hsx-bash-5.3p9/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
[36mInstall the project...[0m
/nix/store/hc49zakwkkyp9zlyl80b71jhxkpn4hsx-bash-5.3p9/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
-- Install configuration: "Release"
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/bin/keepassxc-cli
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/bin/keepassxc
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_ar.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_be.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_bg.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_ca.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_cs.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_da.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_de.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_el.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_en_GB.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_en_US.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_es.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_et.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_fi.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_fil.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_fr.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_fr_CA.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_gl.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_he.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_hr.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_hu.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_id.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_it.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_ja.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_kab.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_km.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_ko.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_lt.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_my.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_nb.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_nl.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_pl.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_pt_BR.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_pt_PT.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_ro.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_ru.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_si.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_sk.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_sl.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_sq.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_sr.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_sv.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_th.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_tr.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_uk.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_vi.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_zh_CN.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_zh_TW.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/translations/keepassxc_en.qm
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/wordlists/eff_large.wordlist
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/mime/packages/keepassxc.xml
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/256x256
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/256x256/apps
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/256x256/apps/keepassxc.png
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps/keepassxc-monochrome-dark.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps/keepassxc.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps/keepassxc-unlocked.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps/keepassxc-locked.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps/keepassxc-monochrome-dark-locked.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps/keepassxc-monochrome-light.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps/keepassxc-monochrome-light-locked.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/mimetypes
-- Up-to-date: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor
-- Up-to-date: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/256x256
-- Up-to-date: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/256x256/apps
-- Up-to-date: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable
-- Up-to-date: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/apps
-- Up-to-date: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/mimetypes
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/icons/hicolor/scalable/mimetypes/application-x-keepassxc.svg
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/applications/org.keepassxc.KeePassXC.desktop
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/polkit-1/actions/org.keepassxc.KeePassXC.policy
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/metainfo/org.keepassxc.KeePassXC.appdata.xml
-- Installing: /nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/icons/application/256x256/apps/keepassxc.png
mv: cannot stat '/nix/store/089rvlmqll5j8wzm4pyjb6b2ngl9yq02-keepassxc-2.8.0/share/keepassxc/docs/': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.05 (Yarara), 26.05.20261102.7dcdd87`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/pa301fp7kqq70sk5cv2ghyibmnyw43sr-source`

### Notify maintainers

@SigmaSquadron 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584008
