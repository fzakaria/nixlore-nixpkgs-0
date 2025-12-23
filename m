From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: fix hash mismatch error
Date: Tue, 23 Dec 2025 03:03:05 +0000
Message-ID: <471318.c3684890325@nixpkgs.nixlore.dev>
In-Reply-To: <471318@nixpkgs.nixlore.dev>
References: <471318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471318#issuecomment-3684890325
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #471318
- Attribute: `fossil`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).fossil.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/4wc2ylq09a441x8c1fih8k06gry4qcgq-fossil-2.27.tar.gz.drv
building '/nix/store/4wc2ylq09a441x8c1fih8k06gry4qcgq-fossil-2.27.tar.gz.drv'...
fossil> structuredAttrs is enabled
fossil> 
fossil> trying https://www.fossil-scm.org/home/tarball/version-2.27/fossil-2.27.tar.gz
fossil>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
fossil>                                  Dload  Upload   Total   Spent    Left  Speed
fossil> 100  7012k 100  7012k   0     0  1476k     0   0:00:04  0:00:04 --:--:--  1476k

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).fossil'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
fossil> bld/json_config_.c:bld/json_config.h \
fossil> bld/json_diff_.c:bld/json_diff.h \
fossil> bld/json_dir_.c:bld/json_dir.h \
fossil> bld/json_finfo_.c:bld/json_finfo.h \
fossil> bld/json_login_.c:bld/json_login.h \
fossil> bld/json_query_.c:bld/json_query.h \
fossil> bld/json_report_.c:bld/json_report.h \
fossil> bld/json_status_.c:bld/json_status.h \
fossil> bld/json_tag_.c:bld/json_tag.h \
fossil> bld/json_timeline_.c:bld/json_timeline.h \
fossil> bld/json_user_.c:bld/json_user.h \
fossil> bld/json_wiki_.c:bld/json_wiki.h \
fossil> bld/leaf_.c:bld/leaf.h \
fossil> bld/loadctrl_.c:bld/loadctrl.h \
fossil> bld/login_.c:bld/login.h \
fossil> bld/lookslike_.c:bld/lookslike.h \
fossil> bld/main_.c:bld/main.h \
fossil> bld/manifest_.c:bld/manifest.h \
fossil> bld/markdown_.c:bld/markdown.h \
fossil> bld/markdown_html_.c:bld/markdown_html.h \
fossil> bld/match_.c:bld/match.h \
fossil> bld/md5_.c:bld/md5.h \
fossil> bld/merge_.c:bld/merge.h \
fossil> bld/merge3_.c:bld/merge3.h \
fossil> bld/moderate_.c:bld/moderate.h \
fossil> bld/name_.c:bld/name.h \
fossil> bld/patch_.c:bld/patch.h \
fossil> bld/path_.c:bld/path.h \
fossil> bld/piechart_.c:bld/piechart.h \
fossil> bld/pikchrshow_.c:bld/pikchrshow.h \
fossil> bld/pivot_.c:bld/pivot.h \
fossil> bld/popen_.c:bld/popen.h \
fossil> bld/pqueue_.c:bld/pqueue.h \
fossil> bld/printf_.c:bld/printf.h \
fossil> bld/publish_.c:bld/publish.h \
fossil> bld/purge_.c:bld/purge.h \
fossil> bld/rebuild_.c:bld/rebuild.h \
fossil> bld/regexp_.c:bld/regexp.h \
fossil> bld/repolist_.c:bld/repolist.h \
fossil> bld/report_.c:bld/report.h \
fossil> bld/robot_.c:bld/robot.h \
fossil> bld/rss_.c:bld/rss.h \
fossil> bld/schema_.c:bld/schema.h \
fossil> bld/search_.c:bld/search.h \
fossil> bld/security_audit_.c:bld/security_audit.h \
fossil> bld/setup_.c:bld/setup.h \
fossil> bld/setupuser_.c:bld/setupuser.h \
fossil> bld/sha1_.c:bld/sha1.h \
fossil> bld/sha1hard_.c:bld/sha1hard.h \
fossil> bld/sha3_.c:bld/sha3.h \
fossil> bld/shun_.c:bld/shun.h \
fossil> bld/sitemap_.c:bld/sitemap.h \
fossil> bld/skins_.c:bld/skins.h \
fossil> bld/smtp_.c:bld/smtp.h \
fossil> bld/sqlcmd_.c:bld/sqlcmd.h \
fossil> bld/stash_.c:bld/stash.h \
fossil> bld/stat_.c:bld/stat.h \
fossil> bld/statrep_.c:bld/statrep.h \
fossil> bld/style_.c:bld/style.h \
fossil> bld/sync_.c:bld/sync.h \
fossil> bld/tag_.c:bld/tag.h \
fossil> bld/tar_.c:bld/tar.h \
fossil> bld/terminal_.c:bld/terminal.h \
fossil> bld/th_main_.c:bld/th_main.h \
fossil> bld/timeline_.c:bld/timeline.h \
fossil> bld/tkt_.c:bld/tkt.h \
fossil> bld/tktsetup_.c:bld/tktsetup.h \
fossil> bld/undo_.c:bld/undo.h \
fossil> bld/unicode_.c:bld/unicode.h \
fossil> bld/unversioned_.c:bld/unversioned.h \
fossil> bld/update_.c:bld/update.h \
fossil> bld/url_.c:bld/url.h \
fossil> bld/user_.c:bld/user.h \
fossil> bld/utf8_.c:bld/utf8.h \
fossil> bld/util_.c:bld/util.h \
fossil> bld/verify_.c:bld/verify.h \
fossil> bld/vfile_.c:bld/vfile.h \
fossil> bld/wiki_.c:bld/wiki.h \
fossil> bld/wikiformat_.c:bld/wikiformat.h \
fossil> bld/winfile_.c:bld/winfile.h \
fossil> bld/winhttp_.c:bld/winhttp.h \
fossil> bld/xfer_.c:bld/xfer.h \
fossil> bld/xfersetup_.c:bld/xfersetup.h \
fossil> bld/zip_.c:bld/zip.h \
fossil> ./extsrc/pikchr.c:bld/pikchr.h \
fossil> ./extsrc/sqlite3.h \
fossil> ./src/th.h \
fossil> bld/VERSION.h
fossil> touch bld/headers
fossil> bld/codecheck1 bld/add_.c bld/ajax_.c bld/alerts_.c bld/allrepo_.c bld/attach_.c bld/backlink_.c bld/backoffice_.c bld/bag_.c bld/bisect_.c bld/blob_.c bld/branch_.c bld/browse_.c bld/builtin_.c bld/bundle_.c bld/cache_.c bld/capabilities_.c bld/captcha_.c bld/cgi_.c bld/chat_.c bld/checkin_.c bld/checkout_.c bld/clearsign_.c bld/clone_.c bld/color_.c bld/comformat_.c bld/configure_.c bld/content_.c bld/cookies_.c bld/db_.c bld/delta_.c bld/deltacmd_.c bld/deltafunc_.c bld/descendants_.c bld/diff_.c bld/diffcmd_.c bld/dispatch_.c bld/doc_.c bld/encode_.c bld/etag_.c bld/event_.c bld/export_.c bld/extcgi_.c bld/file_.c bld/fileedit_.c bld/finfo_.c bld/foci_.c bld/forum_.c bld/fshell_.c bld/fusefs_.c bld/fuzz_.c bld/glob_.c bld/graph_.c bld/gzip_.c bld/hname_.c bld/hook_.c bld/http_.c bld/http_socket_.c bld/http_ssl_.c bld/http_transport_.c bld/import_.c bld/info_.c bld/interwiki_.c bld/json_.c bld/json_artifact_.c bld/json_branch_.c bld/json_config_.c bld/json_diff_.c bld/json_dir_.c bld/json_finfo_.c bld/json_login_.c bld/json_query_.c bld/json_report_.c bld/json_status_.c bld/json_tag_.c bld/json_timeline_.c bld/json_user_.c bld/json_wiki_.c bld/leaf_.c bld/loadctrl_.c bld/login_.c bld/lookslike_.c bld/main_.c bld/manifest_.c bld/markdown_.c bld/markdown_html_.c bld/match_.c bld/md5_.c bld/merge_.c bld/merge3_.c bld/moderate_.c bld/name_.c bld/patch_.c bld/path_.c bld/piechart_.c bld/pikchrshow_.c bld/pivot_.c bld/popen_.c bld/pqueue_.c bld/printf_.c bld/publish_.c bld/purge_.c bld/rebuild_.c bld/regexp_.c bld/repolist_.c bld/report_.c bld/robot_.c bld/rss_.c bld/schema_.c bld/search_.c bld/security_audit_.c bld/setup_.c bld/setupuser_.c bld/sha1_.c bld/sha1hard_.c bld/sha3_.c bld/shun_.c bld/sitemap_.c bld/skins_.c bld/smtp_.c bld/sqlcmd_.c bld/stash_.c bld/stat_.c bld/statrep_.c bld/style_.c bld/sync_.c bld/tag_.c bld/tar_.c bld/terminal_.c bld/th_main_.c bld/timeline_.c bld/tkt_.c bld/tktsetup_.c bld/undo_.c bld/unicode_.c bld/unversioned_.c bld/update_.c bld/url_.c bld/user_.c bld/utf8_.c bld/util_.c bld/verify_.c bld/vfile_.c bld/wiki_.c bld/wikiformat_.c bld/winfile_.c bld/winhttp_.c bld/xfer_.c bld/xfersetup_.c bld/zip_.c
fossil> gcc -Wall -Wdeclaration-after-statement -DFOSSIL_ENABLE_JSON -DFOSSIL_DYNAMIC_BUILD=1  -g -Os -DHAVE_AUTOCONFIG_H  -o fossil bld/sqlite3.o bld/linenoise.o bld/pikchr.o bld/shell.o bld/th.o bld/th_lang.o bld/th_tcl.o bld/cson_amalgamation.o bld/add.o bld/ajax.o bld/alerts.o bld/allrepo.o bld/attach.o bld/backlink.o bld/backoffice.o bld/bag.o bld/bisect.o bld/blob.o bld/branch.o bld/browse.o bld/builtin.o bld/bundle.o bld/cache.o bld/capabilities.o bld/captcha.o bld/cgi.o bld/chat.o bld/checkin.o bld/checkout.o bld/clearsign.o bld/clone.o bld/color.o bld/comformat.o bld/configure.o bld/content.o bld/cookies.o bld/db.o bld/delta.o bld/deltacmd.o bld/deltafunc.o bld/descendants.o bld/diff.o bld/diffcmd.o bld/dispatch.o bld/doc.o bld/encode.o bld/etag.o bld/event.o bld/export.o bld/extcgi.o bld/file.o bld/fileedit.o bld/finfo.o bld/foci.o bld/forum.o bld/fshell.o bld/fusefs.o bld/fuzz.o bld/glob.o bld/graph.o bld/gzip.o bld/hname.o bld/hook.o bld/http.o bld/http_socket.o bld/http_ssl.o bld/http_transport.o bld/import.o bld/info.o bld/interwiki.o bld/json.o bld/json_artifact.o bld/json_branch.o bld/json_config.o bld/json_diff.o bld/json_dir.o bld/json_finfo.o bld/json_login.o bld/json_query.o bld/json_report.o bld/json_status.o bld/json_tag.o bld/json_timeline.o bld/json_user.o bld/json_wiki.o bld/leaf.o bld/loadctrl.o bld/login.o bld/lookslike.o bld/main.o bld/manifest.o bld/markdown.o bld/markdown_html.o bld/match.o bld/md5.o bld/merge.o bld/merge3.o bld/moderate.o bld/name.o bld/patch.o bld/path.o bld/piechart.o bld/pikchrshow.o bld/pivot.o bld/popen.o bld/pqueue.o bld/printf.o bld/publish.o bld/purge.o bld/rebuild.o bld/regexp.o bld/repolist.o bld/report.o bld/robot.o bld/rss.o bld/schema.o bld/search.o bld/security_audit.o bld/setup.o bld/setupuser.o bld/sha1.o bld/sha1hard.o bld/sha3.o bld/shun.o bld/sitemap.o bld/skins.o bld/smtp.o bld/sqlcmd.o bld/stash.o bld/stat.o bld/statrep.o bld/style.o bld/sync.o bld/tag.o bld/tar.o bld/terminal.o bld/th_main.o bld/timeline.o bld/tkt.o bld/tktsetup.o bld/undo.o bld/unicode.o bld/unversioned.o bld/update.o bld/url.o bld/user.o bld/utf8.o bld/util.o bld/verify.o bld/vfile.o bld/wiki.o bld/wikiformat.o bld/winfile.o bld/winhttp.o bld/xfer.o bld/xfersetup.o bld/zip.o -lresolv -lssl -lcrypto -lz -ldl -lpthread -lm
fossil> mkdir -p /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27/bin
fossil> cp fossil /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27/bin
fossil> Running phase: fixupPhase
fossil> shrinking RPATHs of ELF executables and libraries in /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27
fossil> shrinking /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27/bin/fossil
fossil> checking for references to /build/ in /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27...
fossil> gzipping man pages under /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27/share/man/
fossil> patching script interpreter paths in /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27
fossil> stripping (with command strip and flags -S -p) in  /nix/store/qvl4ldivhqx20djs2wgzv57ggysq2cb6-fossil-2.27/bin
```
