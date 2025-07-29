From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: platformio
Date: Tue, 29 Jul 2025 05:08:23 +0000
Message-ID: <429263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429263
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build `pkgs.platformio`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303270794

### Relevant log output
```console
/tpls/qtcreator
copying platformio/project/integration/tpls/qtcreator/platformio.cflags.tpl -> build/lib/platformio/project/integration/tpls/qtcreator
copying platformio/project/integration/tpls/qtcreator/platformio.config.tpl -> build/lib/platformio/project/integration/tpls/qtcreator
copying platformio/project/integration/tpls/qtcreator/platformio.creator.tpl -> build/lib/platformio/project/integration/tpls/qtcreator
copying platformio/project/integration/tpls/qtcreator/platformio.cxxflags.tpl -> build/lib/platformio/project/integration/tpls/qtcreator
copying platformio/project/integration/tpls/qtcreator/platformio.files.tpl -> build/lib/platformio/project/integration/tpls/qtcreator
copying platformio/project/integration/tpls/qtcreator/platformio.includes.tpl -> build/lib/platformio/project/integration/tpls/qtcreator
creating build/lib/platformio/project/integration/tpls/sublimetext
copying platformio/project/integration/tpls/sublimetext/platformio.sublime-project.tpl -> build/lib/platformio/project/integration/tpls/sublimetext
creating build/lib/platformio/project/integration/tpls/visualstudio
copying platformio/project/integration/tpls/visualstudio/platformio.vcxproj.filters.tpl -> build/lib/platformio/project/integration/tpls/visualstudio
copying platformio/project/integration/tpls/visualstudio/platformio.vcxproj.tpl -> build/lib/platformio/project/integration/tpls/visualstudio
creating build/lib/platformio/project/integration/tpls/clion
copying platformio/project/integration/tpls/clion/.gitignore.tpl -> build/lib/platformio/project/integration/tpls/clion
creating build/lib/platformio/project/integration/tpls/eclipse
copying platformio/project/integration/tpls/eclipse/.cproject.tpl -> build/lib/platformio/project/integration/tpls/eclipse
copying platformio/project/integration/tpls/eclipse/.project.tpl -> build/lib/platformio/project/integration/tpls/eclipse
creating build/lib/platformio/project/integration/tpls/emacs
copying platformio/project/integration/tpls/emacs/.ccls.tpl -> build/lib/platformio/project/integration/tpls/emacs
copying platformio/project/integration/tpls/emacs/.gitignore.tpl -> build/lib/platformio/project/integration/tpls/emacs
copying platformio/project/integration/tpls/qtcreator/.gitignore.tpl -> build/lib/platformio/project/integration/tpls/qtcreator
copying platformio/project/integration/tpls/sublimetext/.ccls.tpl -> build/lib/platformio/project/integration/tpls/sublimetext
creating build/lib/platformio/project/integration/tpls/vim
copying platformio/project/integration/tpls/vim/.ccls.tpl -> build/lib/platformio/project/integration/tpls/vim
copying platformio/project/integration/tpls/vim/.gitignore.tpl -> build/lib/platformio/project/integration/tpls/vim
creating build/lib/platformio/project/integration/tpls/vscode
copying platformio/project/integration/tpls/vscode/.gitignore.tpl -> build/lib/platformio/project/integration/tpls/vscode
creating build/lib/platformio/project/integration/tpls/eclipse/.settings
copying platformio/project/integration/tpls/eclipse/.settings/PlatformIO Debugger.launch.tpl -> build/lib/platformio/project/integration/tpls/eclipse/.settings
copying platformio/project/integration/tpls/eclipse/.settings/language.settings.xml.tpl -> build/lib/platformio/project/integration/tpls/eclipse/.settings
copying platformio/project/integration/tpls/eclipse/.settings/org.eclipse.cdt.core.prefs.tpl -> build/lib/platformio/project/integration/tpls/eclipse/.settings
creating build/lib/platformio/project/integration/tpls/vscode/.vscode
copying platformio/project/integration/tpls/vscode/.vscode/c_cpp_properties.json.tpl -> build/lib/platformio/project/integration/tpls/vscode/.vscode
copying platformio/project/integration/tpls/vscode/.vscode/extensions.json.tpl -> build/lib/platformio/project/integration/tpls/vscode/.vscode
copying platformio/project/integration/tpls/vscode/.vscode/launch.json.tpl -> build/lib/platformio/project/integration/tpls/vscode/.vscode
creating build/lib/platformio/project/integration/tpls/netbeans/nbproject
copying platformio/project/integration/tpls/netbeans/nbproject/configurations.xml.tpl -> build/lib/platformio/project/integration/tpls/netbeans/nbproject
copying platformio/project/integration/tpls/netbeans/nbproject/project.xml.tpl -> build/lib/platformio/project/integration/tpls/netbeans/nbproject
creating build/lib/platformio/project/integration/tpls/netbeans/nbproject/private
copying platformio/project/integration/tpls/netbeans/nbproject/private/configurations.xml.tpl -> build/lib/platformio/project/integration/tpls/netbeans/nbproject/private
copying platformio/project/integration/tpls/netbeans/nbproject/private/launcher.properties.tpl -> build/lib/platformio/project/integration/tpls/netbeans/nbproject/private
copying platformio/project/integration/tpls/netbeans/nbproject/private/private.xml.tpl -> build/lib/platformio/project/integration/tpls/netbeans/nbproject/private
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/platformio
copying build/lib/platformio/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/__main__.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/app.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/cache.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/cli.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/compat.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/dependencies.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/fs.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/http.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/public.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/telemetry.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/util.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/maintenance.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/proc.py -> build/bdist.linux-x86_64/wheel/./platformio
copying build/lib/platformio/exception.py -> build/bdist.linux-x86_64/wheel/./platformio
creating build/bdist.linux-x86_64/wheel/platformio/account
copying build/lib/platformio/account/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/account
copying build/lib/platformio/account/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/account
copying build/lib/platformio/account/client.py -> build/bdist.linux-x86_64/wheel/./platformio/account
copying build/lib/platformio/account/validate.py -> build/bdist.linux-x86_64/wheel/./platformio/account
creating build/bdist.linux-x86_64/wheel/platformio/account/commands
copying build/lib/platformio/account/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/destroy.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/forgot.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/login.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/logout.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/password.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/register.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/show.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/token.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
copying build/lib/platformio/account/commands/update.py -> build/bdist.linux-x86_64/wheel/./platformio/account/commands
creating build/bdist.linux-x86_64/wheel/platformio/account/org
copying build/lib/platformio/account/org/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org
copying build/lib/platformio/account/org/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org
creating build/bdist.linux-x86_64/wheel/platformio/account/org/commands
copying build/lib/platformio/account/org/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org/commands
copying build/lib/platformio/account/org/commands/add.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org/commands
copying build/lib/platformio/account/org/commands/create.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org/commands
copying build/lib/platformio/account/org/commands/destroy.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org/commands
copying build/lib/platformio/account/org/commands/list.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org/commands
copying build/lib/platformio/account/org/commands/remove.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org/commands
copying build/lib/platformio/account/org/commands/update.py -> build/bdist.linux-x86_64/wheel/./platformio/account/org/commands
creating build/bdist.linux-x86_64/wheel/platformio/account/team
copying build/lib/platformio/account/team/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team
copying build/lib/platformio/account/team/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team
creating build/bdist.linux-x86_64/wheel/platformio/account/team/commands
copying build/lib/platformio/account/team/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team/commands
copying build/lib/platformio/account/team/commands/add.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team/commands
copying build/lib/platformio/account/team/commands/create.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team/commands
copying build/lib/platformio/account/team/commands/destroy.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team/commands
copying build/lib/platformio/account/team/commands/list.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team/commands
copying build/lib/platformio/account/team/commands/remove.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team/commands
copying build/lib/platformio/account/team/commands/update.py -> build/bdist.linux-x86_64/wheel/./platformio/account/team/commands
creating build/bdist.linux-x86_64/wheel/platformio/builder
copying build/lib/platformio/builder/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/builder
copying build/lib/platformio/builder/main.py -> build/bdist.linux-x86_64/wheel/./platformio/builder
creating build/bdist.linux-x86_64/wheel/platformio/builder/tools
copying build/lib/platformio/builder/tools/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/pioasm.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piobuild.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piohooks.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/pioino.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piointegration.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piolib.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piomaxlen.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piomisc.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/pioplatform.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/pioproject.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piosize.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piotarget.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/piotest.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
copying build/lib/platformio/builder/tools/pioupload.py -> build/bdist.linux-x86_64/wheel/./platformio/builder/tools
creating build/bdist.linux-x86_64/wheel/platformio/check
copying build/lib/platformio/check/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/check
copying build/lib/platformio/check/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/check
copying build/lib/platformio/check/defect.py -> build/bdist.linux-x86_64/wheel/./platformio/check
creating build/bdist.linux-x86_64/wheel/platformio/check/tools
copying build/lib/platformio/check/tools/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/check/tools
copying build/lib/platformio/check/tools/base.py -> build/bdist.linux-x86_64/wheel/./platformio/check/tools
copying build/lib/platformio/check/tools/clangtidy.py -> build/bdist.linux-x86_64/wheel/./platformio/check/tools
copying build/lib/platformio/check/tools/cppcheck.py -> build/bdist.linux-x86_64/wheel/./platformio/check/tools
copying build/lib/platformio/check/tools/pvsstudio.py -> build/bdist.linux-x86_64/wheel/./platformio/check/tools
creating build/bdist.linux-x86_64/wheel/platformio/commands
copying build/lib/platformio/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
copying build/lib/platformio/commands/boards.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
copying build/lib/platformio/commands/ci.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
copying build/lib/platformio/commands/lib.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
copying build/lib/platformio/commands/platform.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
copying build/lib/platformio/commands/settings.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
copying build/lib/platformio/commands/update.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
copying build/lib/platformio/commands/upgrade.py -> build/bdist.linux-x86_64/wheel/./platformio/commands
creating build/bdist.linux-x86_64/wheel/platformio/commands/device
copying build/lib/platformio/commands/device/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/commands/device
creating build/bdist.linux-x86_64/wheel/platformio/debug
copying build/lib/platformio/debug/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/debug
copying build/lib/platformio/debug/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/debug
copying build/lib/platformio/debug/exception.py -> build/bdist.linux-x86_64/wheel/./platformio/debug
copying build/lib/platformio/debug/helpers.py -> build/bdist.linux-x86_64/wheel/./platformio/debug
creating build/bdist.linux-x86_64/wheel/platformio/debug/config
copying build/lib/platformio/debug/config/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/base.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/blackmagic.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/factory.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/generic.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/jlink.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/mspdebug.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/native.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/qemu.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
copying build/lib/platformio/debug/config/renode.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/config
creating build/bdist.linux-x86_64/wheel/platformio/debug/process
copying build/lib/platformio/debug/process/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/process
copying build/lib/platformio/debug/process/base.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/process
copying build/lib/platformio/debug/process/client.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/process
copying build/lib/platformio/debug/process/gdb.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/process
copying build/lib/platformio/debug/process/server.py -> build/bdist.linux-x86_64/wheel/./platformio/debug/process
creating build/bdist.linux-x86_64/wheel/platformio/device
copying build/lib/platformio/device/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/device
copying build/lib/platformio/device/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/device
copying build/lib/platformio/device/finder.py -> build/bdist.linux-x86_64/wheel/./platformio/device
creating build/bdist.linux-x86_64/wheel/platformio/device/list
copying build/lib/platformio/device/list/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/device/list
copying build/lib/platformio/device/list/command.py -> build/bdist.linux-x86_64/wheel/./platformio/device/list
copying build/lib/platformio/device/list/util.py -> build/bdist.linux-x86_64/wheel/./platformio/device/list
creating build/bdist.linux-x86_64/wheel/platformio/device/monitor
copying build/lib/platformio/device/monitor/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor
copying build/lib/platformio/device/monitor/command.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor
copying build/lib/platformio/device/monitor/terminal.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor
creating build/bdist.linux-x86_64/wheel/platformio/device/monitor/filters
copying build/lib/platformio/device/monitor/filters/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor/filters
copying build/lib/platformio/device/monitor/filters/base.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor/filters
copying build/lib/platformio/device/monitor/filters/hexlify.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor/filters
copying build/lib/platformio/device/monitor/filters/log2file.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor/filters
copying build/lib/platformio/device/monitor/filters/send_on_enter.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor/filters
copying build/lib/platformio/device/monitor/filters/time.py -> build/bdist.linux-x86_64/wheel/./platformio/device/monitor/filters
creating build/bdist.linux-x86_64/wheel/platformio/home
copying build/lib/platformio/home/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/home
copying build/lib/platformio/home/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/home
copying build/lib/platformio/home/run.py -> build/bdist.linux-x86_64/wheel/./platformio/home
creating build/bdist.linux-x86_64/wheel/platformio/home/rpc
copying build/lib/platformio/home/rpc/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc
copying build/lib/platformio/home/rpc/server.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc
creating build/bdist.linux-x86_64/wheel/platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/account.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/app.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/base.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/ide.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/misc.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/os.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/piocore.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/platform.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/project.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
copying build/lib/platformio/home/rpc/handlers/registry.py -> build/bdist.linux-x86_64/wheel/./platformio/home/rpc/handlers
creating build/bdist.linux-x86_64/wheel/platformio/package
copying build/lib/platformio/package/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/download.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/exception.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/lockfile.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/meta.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/pack.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/unpack.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/vcsclient.py -> build/bdist.linux-x86_64/wheel/./platformio/package
copying build/lib/platformio/package/version.py -> build/bdist.linux-x86_64/wheel/./platformio/package
creating build/bdist.linux-x86_64/wheel/platformio/package/commands
copying build/lib/platformio/package/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/exec.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/install.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/list.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/outdated.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/pack.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/publish.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/search.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/show.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/uninstall.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/unpublish.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
copying build/lib/platformio/package/commands/update.py -> build/bdist.linux-x86_64/wheel/./platformio/package/commands
creating build/bdist.linux-x86_64/wheel/platformio/package/manager
copying build/lib/platformio/package/manager/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/_download.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/_install.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/_legacy.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/_registry.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/_symlink.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/_uninstall.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/_update.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/base.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/core.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/library.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/platform.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
copying build/lib/platformio/package/manager/tool.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manager
creating build/bdist.linux-x86_64/wheel/platformio/package/manifest
copying build/lib/platformio/package/manifest/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manifest
copying build/lib/platformio/package/manifest/parser.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manifest
copying build/lib/platformio/package/manifest/schema.py -> build/bdist.linux-x86_64/wheel/./platformio/package/manifest
creating build/bdist.linux-x86_64/wheel/platformio/platform
copying build/lib/platformio/platform/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/platform
copying build/lib/platformio/platform/_packages.py -> build/bdist.linux-x86_64/wheel/./platformio/platform
copying build/lib/platformio/platform/base.py -> build/bdist.linux-x86_64/wheel/./platformio/platform
copying build/lib/platformio/platform/board.py -> build/bdist.linux-x86_64/wheel/./platformio/platform
copying build/lib/platformio/platform/exception.py -> build/bdist.linux-x86_64/wheel/./platformio/platform
copying build/lib/platformio/platform/factory.py -> build/bdist.linux-x86_64/wheel/./platformio/platform
copying build/lib/platformio/platform/_run.py -> build/bdist.linux-x86_64/wheel/./platformio/platform
creating build/bdist.linux-x86_64/wheel/platformio/project
copying build/lib/platformio/project/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/project
copying build/lib/platformio/project/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/project
copying build/lib/platformio/project/config.py -> build/bdist.linux-x86_64/wheel/./platformio/project
copying build/lib/platformio/project/exception.py -> build/bdist.linux-x86_64/wheel/./platformio/project
copying build/lib/platformio/project/helpers.py -> build/bdist.linux-x86_64/wheel/./platformio/project
copying build/lib/platformio/project/options.py -> build/bdist.linux-x86_64/wheel/./platformio/project
copying build/lib/platformio/project/savedeps.py -> build/bdist.linux-x86_64/wheel/./platformio/project
creating build/bdist.linux-x86_64/wheel/platformio/project/commands
copying build/lib/platformio/project/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/project/commands
copying build/lib/platformio/project/commands/config.py -> build/bdist.linux-x86_64/wheel/./platformio/project/commands
copying build/lib/platformio/project/commands/init.py -> build/bdist.linux-x86_64/wheel/./platformio/project/commands
copying build/lib/platformio/project/commands/metadata.py -> build/bdist.linux-x86_64/wheel/./platformio/project/commands
creating build/bdist.linux-x86_64/wheel/platformio/project/integration
copying build/lib/platformio/project/integration/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/project/integration
copying build/lib/platformio/project/integration/generator.py -> build/bdist.linux-x86_64/wheel/./platformio/project/integration
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/codeblocks
copying build/lib/platformio/project/integration/tpls/codeblocks/platformio.cbp.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/codeblocks
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/Makefile.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/platformio.cflags.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/platformio.config.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/platformio.creator.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/platformio.cxxflags.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/platformio.files.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/platformio.includes.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
copying build/lib/platformio/project/integration/tpls/qtcreator/.gitignore.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/qtcreator
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/sublimetext
copying build/lib/platformio/project/integration/tpls/sublimetext/platformio.sublime-project.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/sublimetext
copying build/lib/platformio/project/integration/tpls/sublimetext/.ccls.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/sublimetext
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/visualstudio
copying build/lib/platformio/project/integration/tpls/visualstudio/platformio.vcxproj.filters.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/visualstudio
copying build/lib/platformio/project/integration/tpls/visualstudio/platformio.vcxproj.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/visualstudio
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/clion
copying build/lib/platformio/project/integration/tpls/clion/.gitignore.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/clion
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/eclipse
copying build/lib/platformio/project/integration/tpls/eclipse/.cproject.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/eclipse
copying build/lib/platformio/project/integration/tpls/eclipse/.project.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/eclipse
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/eclipse/.settings
copying build/lib/platformio/project/integration/tpls/eclipse/.settings/PlatformIO Debugger.launch.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/eclipse/.settings
copying build/lib/platformio/project/integration/tpls/eclipse/.settings/language.settings.xml.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/eclipse/.settings
copying build/lib/platformio/project/integration/tpls/eclipse/.settings/org.eclipse.cdt.core.prefs.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/eclipse/.settings
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/emacs
copying build/lib/platformio/project/integration/tpls/emacs/.ccls.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/emacs
copying build/lib/platformio/project/integration/tpls/emacs/.gitignore.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/emacs
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/vim
copying build/lib/platformio/project/integration/tpls/vim/.ccls.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/vim
copying build/lib/platformio/project/integration/tpls/vim/.gitignore.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/vim
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/vscode
copying build/lib/platformio/project/integration/tpls/vscode/.gitignore.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/vscode
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/vscode/.vscode
copying build/lib/platformio/project/integration/tpls/vscode/.vscode/c_cpp_properties.json.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/vscode/.vscode
copying build/lib/platformio/project/integration/tpls/vscode/.vscode/extensions.json.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/vscode/.vscode
copying build/lib/platformio/project/integration/tpls/vscode/.vscode/launch.json.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/vscode/.vscode
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/netbeans
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/netbeans/nbproject
copying build/lib/platformio/project/integration/tpls/netbeans/nbproject/configurations.xml.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/netbeans/nbproject
copying build/lib/platformio/project/integration/tpls/netbeans/nbproject/project.xml.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/netbeans/nbproject
creating build/bdist.linux-x86_64/wheel/platformio/project/integration/tpls/netbeans/nbproject/private
copying build/lib/platformio/project/integration/tpls/netbeans/nbproject/private/configurations.xml.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/netbeans/nbproject/private
copying build/lib/platformio/project/integration/tpls/netbeans/nbproject/private/launcher.properties.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/netbeans/nbproject/private
copying build/lib/platformio/project/integration/tpls/netbeans/nbproject/private/private.xml.tpl -> build/bdist.linux-x86_64/wheel/./platformio/project/integration/tpls/netbeans/nbproject/private
creating build/bdist.linux-x86_64/wheel/platformio/registry
copying build/lib/platformio/registry/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/registry
copying build/lib/platformio/registry/client.py -> build/bdist.linux-x86_64/wheel/./platformio/registry
copying build/lib/platformio/registry/mirror.py -> build/bdist.linux-x86_64/wheel/./platformio/registry
creating build/bdist.linux-x86_64/wheel/platformio/registry/access
copying build/lib/platformio/registry/access/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access
copying build/lib/platformio/registry/access/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access
copying build/lib/platformio/registry/access/validate.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access
creating build/bdist.linux-x86_64/wheel/platformio/registry/access/commands
copying build/lib/platformio/registry/access/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access/commands
copying build/lib/platformio/registry/access/commands/grant.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access/commands
copying build/lib/platformio/registry/access/commands/list.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access/commands
copying build/lib/platformio/registry/access/commands/private.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access/commands
copying build/lib/platformio/registry/access/commands/public.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access/commands
copying build/lib/platformio/registry/access/commands/revoke.py -> build/bdist.linux-x86_64/wheel/./platformio/registry/access/commands
creating build/bdist.linux-x86_64/wheel/platformio/remote
copying build/lib/platformio/remote/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/remote
copying build/lib/platformio/remote/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/remote
copying build/lib/platformio/remote/projectsync.py -> build/bdist.linux-x86_64/wheel/./platformio/remote
creating build/bdist.linux-x86_64/wheel/platformio/remote/ac
copying build/lib/platformio/remote/ac/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/ac
copying build/lib/platformio/remote/ac/base.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/ac
copying build/lib/platformio/remote/ac/process.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/ac
copying build/lib/platformio/remote/ac/psync.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/ac
copying build/lib/platformio/remote/ac/serial.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/ac
creating build/bdist.linux-x86_64/wheel/platformio/remote/client
copying build/lib/platformio/remote/client/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/agent_list.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/agent_service.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/async_base.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/base.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/device_list.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/device_monitor.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/run_or_test.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
copying build/lib/platformio/remote/client/update_core.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/client
creating build/bdist.linux-x86_64/wheel/platformio/remote/factory
copying build/lib/platformio/remote/factory/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/factory
copying build/lib/platformio/remote/factory/client.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/factory
copying build/lib/platformio/remote/factory/ssl.py -> build/bdist.linux-x86_64/wheel/./platformio/remote/factory
creating build/bdist.linux-x86_64/wheel/platformio/run
copying build/lib/platformio/run/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/run
copying build/lib/platformio/run/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/run
copying build/lib/platformio/run/helpers.py -> build/bdist.linux-x86_64/wheel/./platformio/run
copying build/lib/platformio/run/processor.py -> build/bdist.linux-x86_64/wheel/./platformio/run
creating build/bdist.linux-x86_64/wheel/platformio/system
copying build/lib/platformio/system/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/system
copying build/lib/platformio/system/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/system
copying build/lib/platformio/system/completion.py -> build/bdist.linux-x86_64/wheel/./platformio/system
copying build/lib/platformio/system/prune.py -> build/bdist.linux-x86_64/wheel/./platformio/system
creating build/bdist.linux-x86_64/wheel/platformio/system/commands
copying build/lib/platformio/system/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/system/commands
copying build/lib/platformio/system/commands/completion.py -> build/bdist.linux-x86_64/wheel/./platformio/system/commands
copying build/lib/platformio/system/commands/info.py -> build/bdist.linux-x86_64/wheel/./platformio/system/commands
copying build/lib/platformio/system/commands/prune.py -> build/bdist.linux-x86_64/wheel/./platformio/system/commands
creating build/bdist.linux-x86_64/wheel/platformio/test
copying build/lib/platformio/test/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/test
copying build/lib/platformio/test/cli.py -> build/bdist.linux-x86_64/wheel/./platformio/test
copying build/lib/platformio/test/exception.py -> build/bdist.linux-x86_64/wheel/./platformio/test
copying build/lib/platformio/test/helpers.py -> build/bdist.linux-x86_64/wheel/./platformio/test
copying build/lib/platformio/test/result.py -> build/bdist.linux-x86_64/wheel/./platformio/test
creating build/bdist.linux-x86_64/wheel/platformio/test/reports
copying build/lib/platformio/test/reports/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/test/reports
copying build/lib/platformio/test/reports/base.py -> build/bdist.linux-x86_64/wheel/./platformio/test/reports
copying build/lib/platformio/test/reports/json.py -> build/bdist.linux-x86_64/wheel/./platformio/test/reports
copying build/lib/platformio/test/reports/junit.py -> build/bdist.linux-x86_64/wheel/./platformio/test/reports
copying build/lib/platformio/test/reports/stdout.py -> build/bdist.linux-x86_64/wheel/./platformio/test/reports
creating build/bdist.linux-x86_64/wheel/platformio/test/runners
copying build/lib/platformio/test/runners/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners
copying build/lib/platformio/test/runners/base.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners
copying build/lib/platformio/test/runners/doctest.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners
copying build/lib/platformio/test/runners/factory.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners
copying build/lib/platformio/test/runners/googletest.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners
copying build/lib/platformio/test/runners/unity.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners
creating build/bdist.linux-x86_64/wheel/platformio/test/runners/readers
copying build/lib/platformio/test/runners/readers/__init__.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners/readers
copying build/lib/platformio/test/runners/readers/native.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners/readers
copying build/lib/platformio/test/runners/readers/serial.py -> build/bdist.linux-x86_64/wheel/./platformio/test/runners/readers
creating build/bdist.linux-x86_64/wheel/platformio/assets
creating build/bdist.linux-x86_64/wheel/platformio/assets/system
copying build/lib/platformio/assets/system/99-platformio-udev.rules -> build/bdist.linux-x86_64/wheel/./platformio/assets/system
running install_egg_info
running egg_info
writing platformio.egg-info/PKG-INFO
writing dependency_links to platformio.egg-info/dependency_links.txt
writing entry points to platformio.egg-info/entry_points.txt
writing requirements to platformio.egg-info/requires.txt
writing top-level names to platformio.egg-info/top_level.txt
reading manifest file 'platformio.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'platformio.egg-info/SOURCES.txt'
Copying platformio.egg-info to build/bdist.linux-x86_64/wheel/./platformio-6.1.18-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/platformio-6.1.18.dist-info/WHEEL
creating '/build/source/dist/.tmp-ap97unhm/platformio-6.1.18-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'platformio/__init__.py'
adding 'platformio/__main__.py'
adding 'platformio/app.py'
adding 'platformio/cache.py'
adding 'platformio/cli.py'
adding 'platformio/compat.py'
adding 'platformio/dependencies.py'
adding 'platformio/exception.py'
adding 'platformio/fs.py'
adding 'platformio/http.py'
adding 'platformio/maintenance.py'
adding 'platformio/proc.py'
adding 'platformio/public.py'
adding 'platformio/telemetry.py'
adding 'platformio/util.py'
adding 'platformio/account/__init__.py'
adding 'platformio/account/cli.py'
adding 'platformio/account/client.py'
adding 'platformio/account/validate.py'
adding 'platformio/account/commands/__init__.py'
adding 'platformio/account/commands/destroy.py'
adding 'platformio/account/commands/forgot.py'
adding 'platformio/account/commands/login.py'
adding 'platformio/account/commands/logout.py'
adding 'platformio/account/commands/password.py'
adding 'platformio/account/commands/register.py'
adding 'platformio/account/commands/show.py'
adding 'platformio/account/commands/token.py'
adding 'platformio/account/commands/update.py'
adding 'platformio/account/org/__init__.py'
adding 'platformio/account/org/cli.py'
adding 'platformio/account/org/commands/__init__.py'
adding 'platformio/account/org/commands/add.py'
adding 'platformio/account/org/commands/create.py'
adding 'platformio/account/org/commands/destroy.py'
adding 'platformio/account/org/commands/list.py'
adding 'platformio/account/org/commands/remove.py'
adding 'platformio/account/org/commands/update.py'
adding 'platformio/account/team/__init__.py'
adding 'platformio/account/team/cli.py'
adding 'platformio/account/team/commands/__init__.py'
adding 'platformio/account/team/commands/add.py'
adding 'platformio/account/team/commands/create.py'
adding 'platformio/account/team/commands/destroy.py'
adding 'platformio/account/team/commands/list.py'
adding 'platformio/account/team/commands/remove.py'
adding 'platformio/account/team/commands/update.py'
adding 'platformio/assets/system/99-platformio-udev.rules'
adding 'platformio/builder/__init__.py'
adding 'platformio/builder/main.py'
adding 'platformio/builder/tools/__init__.py'
adding 'platformio/builder/tools/pioasm.py'
adding 'platformio/builder/tools/piobuild.py'
adding 'platformio/builder/tools/piohooks.py'
adding 'platformio/builder/tools/pioino.py'
adding 'platformio/builder/tools/piointegration.py'
adding 'platformio/builder/tools/piolib.py'
adding 'platformio/builder/tools/piomaxlen.py'
adding 'platformio/builder/tools/piomisc.py'
adding 'platformio/builder/tools/pioplatform.py'
adding 'platformio/builder/tools/pioproject.py'
adding 'platformio/builder/tools/piosize.py'
adding 'platformio/builder/tools/piotarget.py'
adding 'platformio/builder/tools/piotest.py'
adding 'platformio/builder/tools/pioupload.py'
adding 'platformio/check/__init__.py'
adding 'platformio/check/cli.py'
adding 'platformio/check/defect.py'
adding 'platformio/check/tools/__init__.py'
adding 'platformio/check/tools/base.py'
adding 'platformio/check/tools/clangtidy.py'
adding 'platformio/check/tools/cppcheck.py'
adding 'platformio/check/tools/pvsstudio.py'
adding 'platformio/commands/__init__.py'
adding 'platformio/commands/boards.py'
adding 'platformio/commands/ci.py'
adding 'platformio/commands/lib.py'
adding 'platformio/commands/platform.py'
adding 'platformio/commands/settings.py'
adding 'platformio/commands/update.py'
adding 'platformio/commands/upgrade.py'
adding 'platformio/commands/device/__init__.py'
adding 'platformio/debug/__init__.py'
adding 'platformio/debug/cli.py'
adding 'platformio/debug/exception.py'
adding 'platformio/debug/helpers.py'
adding 'platformio/debug/config/__init__.py'
adding 'platformio/debug/config/base.py'
adding 'platformio/debug/config/blackmagic.py'
adding 'platformio/debug/config/factory.py'
adding 'platformio/debug/config/generic.py'
adding 'platformio/debug/config/jlink.py'
adding 'platformio/debug/config/mspdebug.py'
adding 'platformio/debug/config/native.py'
adding 'platformio/debug/config/qemu.py'
adding 'platformio/debug/config/renode.py'
adding 'platformio/debug/process/__init__.py'
adding 'platformio/debug/process/base.py'
adding 'platformio/debug/process/client.py'
adding 'platformio/debug/process/gdb.py'
adding 'platformio/debug/process/server.py'
adding 'platformio/device/__init__.py'
adding 'platformio/device/cli.py'
adding 'platformio/device/finder.py'
adding 'platformio/device/list/__init__.py'
adding 'platformio/device/list/command.py'
adding 'platformio/device/list/util.py'
adding 'platformio/device/monitor/__init__.py'
adding 'platformio/device/monitor/command.py'
adding 'platformio/device/monitor/terminal.py'
adding 'platformio/device/monitor/filters/__init__.py'
adding 'platformio/device/monitor/filters/base.py'
adding 'platformio/device/monitor/filters/hexlify.py'
adding 'platformio/device/monitor/filters/log2file.py'
adding 'platformio/device/monitor/filters/send_on_enter.py'
adding 'platformio/device/monitor/filters/time.py'
adding 'platformio/home/__init__.py'
adding 'platformio/home/cli.py'
adding 'platformio/home/run.py'
adding 'platformio/home/rpc/__init__.py'
adding 'platformio/home/rpc/server.py'
adding 'platformio/home/rpc/handlers/__init__.py'
adding 'platformio/home/rpc/handlers/account.py'
adding 'platformio/home/rpc/handlers/app.py'
adding 'platformio/home/rpc/handlers/base.py'
adding 'platformio/home/rpc/handlers/ide.py'
adding 'platformio/home/rpc/handlers/misc.py'
adding 'platformio/home/rpc/handlers/os.py'
adding 'platformio/home/rpc/handlers/piocore.py'
adding 'platformio/home/rpc/handlers/platform.py'
adding 'platformio/home/rpc/handlers/project.py'
adding 'platformio/home/rpc/handlers/registry.py'
adding 'platformio/package/__init__.py'
adding 'platformio/package/cli.py'
adding 'platformio/package/download.py'
adding 'platformio/package/exception.py'
adding 'platformio/package/lockfile.py'
adding 'platformio/package/meta.py'
adding 'platformio/package/pack.py'
adding 'platformio/package/unpack.py'
adding 'platformio/package/vcsclient.py'
adding 'platformio/package/version.py'
adding 'platformio/package/commands/__init__.py'
adding 'platformio/package/commands/exec.py'
adding 'platformio/package/commands/install.py'
adding 'platformio/package/commands/list.py'
adding 'platformio/package/commands/outdated.py'
adding 'platformio/package/commands/pack.py'
adding 'platformio/package/commands/publish.py'
adding 'platformio/package/commands/search.py'
adding 'platformio/package/commands/show.py'
adding 'platformio/package/commands/uninstall.py'
adding 'platformio/package/commands/unpublish.py'
adding 'platformio/package/commands/update.py'
adding 'platformio/package/manager/__init__.py'
adding 'platformio/package/manager/_download.py'
adding 'platformio/package/manager/_install.py'
adding 'platformio/package/manager/_legacy.py'
adding 'platformio/package/manager/_registry.py'
adding 'platformio/package/manager/_symlink.py'
adding 'platformio/package/manager/_uninstall.py'
adding 'platformio/package/manager/_update.py'
adding 'platformio/package/manager/base.py'
adding 'platformio/package/manager/core.py'
adding 'platformio/package/manager/library.py'
adding 'platformio/package/manager/platform.py'
adding 'platformio/package/manager/tool.py'
adding 'platformio/package/manifest/__init__.py'
adding 'platformio/package/manifest/parser.py'
adding 'platformio/package/manifest/schema.py'
adding 'platformio/platform/__init__.py'
adding 'platformio/platform/_packages.py'
adding 'platformio/platform/_run.py'
adding 'platformio/platform/base.py'
adding 'platformio/platform/board.py'
adding 'platformio/platform/exception.py'
adding 'platformio/platform/factory.py'
adding 'platformio/project/__init__.py'
adding 'platformio/project/cli.py'
adding 'platformio/project/config.py'
adding 'platformio/project/exception.py'
adding 'platformio/project/helpers.py'
adding 'platformio/project/options.py'
adding 'platformio/project/savedeps.py'
adding 'platformio/project/commands/__init__.py'
adding 'platformio/project/commands/config.py'
adding 'platformio/project/commands/init.py'
adding 'platformio/project/commands/metadata.py'
adding 'platformio/project/integration/__init__.py'
adding 'platformio/project/integration/generator.py'
adding 'platformio/project/integration/tpls/clion/.gitignore.tpl'
adding 'platformio/project/integration/tpls/codeblocks/platformio.cbp.tpl'
adding 'platformio/project/integration/tpls/eclipse/.cproject.tpl'
adding 'platformio/project/integration/tpls/eclipse/.project.tpl'
adding 'platformio/project/integration/tpls/eclipse/.settings/PlatformIO Debugger.launch.tpl'
adding 'platformio/project/integration/tpls/eclipse/.settings/language.settings.xml.tpl'
adding 'platformio/project/integration/tpls/eclipse/.settings/org.eclipse.cdt.core.prefs.tpl'
adding 'platformio/project/integration/tpls/emacs/.ccls.tpl'
adding 'platformio/project/integration/tpls/emacs/.gitignore.tpl'
adding 'platformio/project/integration/tpls/netbeans/nbproject/configurations.xml.tpl'
adding 'platformio/project/integration/tpls/netbeans/nbproject/project.xml.tpl'
adding 'platformio/project/integration/tpls/netbeans/nbproject/private/configurations.xml.tpl'
adding 'platformio/project/integration/tpls/netbeans/nbproject/private/launcher.properties.tpl'
adding 'platformio/project/integration/tpls/netbeans/nbproject/private/private.xml.tpl'
adding 'platformio/project/integration/tpls/qtcreator/.gitignore.tpl'
adding 'platformio/project/integration/tpls/qtcreator/Makefile.tpl'
adding 'platformio/project/integration/tpls/qtcreator/platformio.cflags.tpl'
adding 'platformio/project/integration/tpls/qtcreator/platformio.config.tpl'
adding 'platformio/project/integration/tpls/qtcreator/platformio.creator.tpl'
adding 'platformio/project/integration/tpls/qtcreator/platformio.cxxflags.tpl'
adding 'platformio/project/integration/tpls/qtcreator/platformio.files.tpl'
adding 'platformio/project/integration/tpls/qtcreator/platformio.includes.tpl'
adding 'platformio/project/integration/tpls/sublimetext/.ccls.tpl'
adding 'platformio/project/integration/tpls/sublimetext/platformio.sublime-project.tpl'
adding 'platformio/project/integration/tpls/vim/.ccls.tpl'
adding 'platformio/project/integration/tpls/vim/.gitignore.tpl'
adding 'platformio/project/integration/tpls/visualstudio/platformio.vcxproj.filters.tpl'
adding 'platformio/project/integration/tpls/visualstudio/platformio.vcxproj.tpl'
adding 'platformio/project/integration/tpls/vscode/.gitignore.tpl'
adding 'platformio/project/integration/tpls/vscode/.vscode/c_cpp_properties.json.tpl'
adding 'platformio/project/integration/tpls/vscode/.vscode/extensions.json.tpl'
adding 'platformio/project/integration/tpls/vscode/.vscode/launch.json.tpl'
adding 'platformio/registry/__init__.py'
adding 'platformio/registry/client.py'
adding 'platformio/registry/mirror.py'
adding 'platformio/registry/access/__init__.py'
adding 'platformio/registry/access/cli.py'
adding 'platformio/registry/access/validate.py'
adding 'platformio/registry/access/commands/__init__.py'
adding 'platformio/registry/access/commands/grant.py'
adding 'platformio/registry/access/commands/list.py'
adding 'platformio/registry/access/commands/private.py'
adding 'platformio/registry/access/commands/public.py'
adding 'platformio/registry/access/commands/revoke.py'
adding 'platformio/remote/__init__.py'
adding 'platformio/remote/cli.py'
adding 'platformio/remote/projectsync.py'
adding 'platformio/remote/ac/__init__.py'
adding 'platformio/remote/ac/base.py'
adding 'platformio/remote/ac/process.py'
adding 'platformio/remote/ac/psync.py'
adding 'platformio/remote/ac/serial.py'
adding 'platformio/remote/client/__init__.py'
adding 'platformio/remote/client/agent_list.py'
adding 'platformio/remote/client/agent_service.py'
adding 'platformio/remote/client/async_base.py'
adding 'platformio/remote/client/base.py'
adding 'platformio/remote/client/device_list.py'
adding 'platformio/remote/client/device_monitor.py'
adding 'platformio/remote/client/run_or_test.py'
adding 'platformio/remote/client/update_core.py'
adding 'platformio/remote/factory/__init__.py'
adding 'platformio/remote/factory/client.py'
adding 'platformio/remote/factory/ssl.py'
adding 'platformio/run/__init__.py'
adding 'platformio/run/cli.py'
adding 'platformio/run/helpers.py'
adding 'platformio/run/processor.py'
adding 'platformio/system/__init__.py'
adding 'platformio/system/cli.py'
adding 'platformio/system/completion.py'
adding 'platformio/system/prune.py'
adding 'platformio/system/commands/__init__.py'
adding 'platformio/system/commands/completion.py'
adding 'platformio/system/commands/info.py'
adding 'platformio/system/commands/prune.py'
adding 'platformio/test/__init__.py'
adding 'platformio/test/cli.py'
adding 'platformio/test/exception.py'
adding 'platformio/test/helpers.py'
adding 'platformio/test/result.py'
adding 'platformio/test/reports/__init__.py'
adding 'platformio/test/reports/base.py'
adding 'platformio/test/reports/json.py'
adding 'platformio/test/reports/junit.py'
adding 'platformio/test/reports/stdout.py'
adding 'platformio/test/runners/__init__.py'
adding 'platformio/test/runners/base.py'
adding 'platformio/test/runners/doctest.py'
adding 'platformio/test/runners/factory.py'
adding 'platformio/test/runners/googletest.py'
adding 'platformio/test/runners/unity.py'
adding 'platformio/test/runners/readers/__init__.py'
adding 'platformio/test/runners/readers/native.py'
adding 'platformio/test/runners/readers/serial.py'
adding 'platformio-6.1.18.dist-info/licenses/LICENSE'
adding 'platformio-6.1.18.dist-info/METADATA'
adding 'platformio-6.1.18.dist-info/WHEEL'
adding 'platformio-6.1.18.dist-info/entry_points.txt'
adding 'platformio-6.1.18.dist-info/top_level.txt'
adding 'platformio-6.1.18.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built platformio-6.1.18-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/platformio-6.1.18...OK
Repacking wheel as ./platformio-6.1.18-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for platformio-6.1.18-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed platformio-6.1.18-py3-none-any.whl
Traceback (most recent call last):
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/bin/platformio", line 8, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/__main__.py", line 134, in main
    maintenance.on_platformio_exit()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/maintenance.py", line 65, in on_platformio_exit
    telemetry.on_exit()
    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/telemetry.py", line 177, in on_exit
    TelemetryLogger().send()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/util.py", line 133, in get_instance
    _instances[cls] = cls(*args, **kwargs)
                      ~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/telemetry.py", line 78, in __init__
    self._http_session = HTTPSession()
                         ~~~~~~~~~~~^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/http.py", line 52, in __init__
    self.headers.update({"User-Agent": app.get_user_agent()})
                                       ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/app.py", line 277, in get_user_agent
    if not get_setting("enable_telemetry"):
           ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/app.py", line 208, in get_setting
    with State() as state:
         ~~~~~^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/app.py", line 88, in __init__
    self.path = resolve_state_path("core_dir", "appstate.json")
                ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib/python3.13/site-packages/platformio/app.py", line 79, in resolve_state_path
    os.makedirs(state_dir)
    ~~~~~~~~~~~^^^^^^^^^^^
  File "<frozen os>", line 228, in makedirs
FileExistsError: [Errno 17] File exists: '/build/.home/.platformio'
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18
checking for references to /build/ in /nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18...
patching script interpreter paths in /nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18
stripping (with command strip and flags -S -p) in  /nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/lib /nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/cyrn0a9jvllb2p2zvqirq7d0b2v2502a-platformio-6.1.18-udev
checking for references to /build/ in /nix/store/cyrn0a9jvllb2p2zvqirq7d0b2v2502a-platformio-6.1.18-udev...
patching script interpreter paths in /nix/store/cyrn0a9jvllb2p2zvqirq7d0b2v2502a-platformio-6.1.18-udev
stripping (with command strip and flags -S -p) in  /nix/store/cyrn0a9jvllb2p2zvqirq7d0b2v2502a-platformio-6.1.18-udev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/j73ynj9p7d84d6nh659vd2fw224a6y0c-platformio-6.1.18-dist
checking for references to /build/ in /nix/store/j73ynj9p7d84d6nh659vd2fw224a6y0c-platformio-6.1.18-dist...
patching script interpreter paths in /nix/store/j73ynj9p7d84d6nh659vd2fw224a6y0c-platformio-6.1.18-dist
Rewriting #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
wrapping `/nix/store/yz3xnnpyj4x9b8bpiyzy51a65v9zddaj-platformio-6.1.18/bin/pio'...
Rewriting #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3.13 to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
```
### Additional context

I've truncated the above log to fit within github's character limit. [Here](https://gist.github.com/stefanboca/b0a6e183ecb2639071196ec341a7965e) is the full log.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250728.17f6bd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/yh9dkyac5khsbgc7ys8742adh9aggbx9-source`

### Notify maintainers

@mogorman

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429263
