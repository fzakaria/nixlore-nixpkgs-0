From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glabels-qt: unstable-2021-02-06 -> unstable-2025-12-03
Date: Tue, 23 Dec 2025 02:51:50 +0000
Message-ID: <472847.c3684861031@nixpkgs.nixlore.dev>
In-Reply-To: <472847@nixpkgs.nixlore.dev>
References: <472847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472847#issuecomment-3684861031
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472847
- Attribute: `glabels-qt`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).glabels-qt.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/64a0f021ixn9wc9f8i9cils3p7x9vg76-source.drv
building '/nix/store/64a0f021ixn9wc9f8i9cils3p7x9vg76-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/jimevins/glabels-qt/archive/refs/tags/3.99-master602.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100  6046k   0  6046k   0     0  6214k     0  --:--:-- --:--:-- --:--:--  6214k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).glabels-qt'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/templates/worldlabel-us-templates.xml
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/templates/zweckform-iso-templates.xml
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/templates/categories.xml
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/templates/paper-sizes.xml
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/templates/vendors.xml
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/man/man1/glabels-qt.1
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/man/man1/glabels-batch-qt.1
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_C.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_C.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_ar.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_bs.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_ca.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_cs.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_da.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_de.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_el.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_en_GB.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_eo.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_es.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_fi.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_fr.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_gl.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_hu.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_id.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_it.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_ja.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_ko.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_lv.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_nb.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_nl.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_oc.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_pl.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_pt_BR.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_pt.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_ro.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_ru.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_sk.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_sl.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_sr@latin.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_sr.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_sv.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_tr.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_uk.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_zh_CN.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_zh_HK.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/glabels_zh_TW.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_ar.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_bs.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_ca.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_cs.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_da.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_de.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_el.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_en_GB.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_eo.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_es.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_fi.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_fr.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_gl.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_hu.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_id.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_it.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_ja.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_ko.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_lv.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_nb.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_nl.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_oc.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_pt_BR.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_pt.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_ro.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_ru.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_sk.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_sl.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_sr@latin.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_sr.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_sv.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_tr.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_uk.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_zh_CN.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_zh_HK.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/glabels-qt/translations/templates_zh_TW.qm
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/applications/glabels-qt.desktop
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/mime/packages/x-glabels-document.mime.xml
glabels-qt-unstable> -- Installing: /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/appdata/glabels-qt.appdata.xml
glabels-qt-unstable> Running phase: qtOwnPathsHook
glabels-qt-unstable> Running phase: fixupPhase
glabels-qt-unstable> wrapping Qt applications in /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/sbin /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/libexec /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/Applications
glabels-qt-unstable> wrapping /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin/glabels-qt
glabels-qt-unstable> wrapping /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin/glabels-batch-qt
glabels-qt-unstable> shrinking RPATHs of ELF executables and libraries in /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03
glabels-qt-unstable> shrinking /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin/.glabels-qt-wrapped
glabels-qt-unstable> shrinking /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin/glabels-qt
glabels-qt-unstable> shrinking /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin/.glabels-batch-qt-wrapped
glabels-qt-unstable> shrinking /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin/glabels-batch-qt
glabels-qt-unstable> checking for references to /build/ in /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03...
glabels-qt-unstable> gzipping man pages under /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/share/man/
glabels-qt-unstable> patching script interpreter paths in /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03
glabels-qt-unstable> stripping (with command strip and flags -S -p) in  /nix/store/1l46yfcngrd1r8m1k22ij5y2rmv4lwfk-glabels-qt-unstable-2025-12-03/bin
glabels-qt-unstable> Running phase: postPatchMkspecs
```
