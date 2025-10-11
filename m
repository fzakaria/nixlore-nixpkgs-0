From: "Frostlefog" <Frostlefog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_mcpelauncher-ui-qt_1.4.0-qt6_=E2=86=92_1.5.?= =?utf-8?q?3-qt6?=
Date: Sat, 11 Oct 2025 00:21:50 +0000
Message-ID: <449636.c3392653714@nixpkgs.nixlore.dev>
In-Reply-To: <449636@nixpkgs.nixlore.dev>
References: <449636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449636#issuecomment-3392653714
X-GitHub-Login: Frostlefog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an error 
`error: builder for '/nix/store/qkvycrbpwvp7gaj05ajpzvlbcvm3b8lg-mcpelauncher-client-1.5.3-qt6.drv' failed with exit code 1;
       last 5 log lines:
       > Running phase: qtPreHook
       > Error: this derivation depends on qtbase, but no wrapping behavior was specified.
       >   - If this is a graphical application, add wrapQtAppsHook to nativeBuildInputs
       >   - If this is a CLI application, add wrapQtAppsNoGuiHook to nativeBuildInputs
       >   - If this is a library or you need custom wrapping logic, set dontWrapQtApps = true
       For full logs, run:
         nix log /nix/store/qkvycrbpwvp7gaj05ajpzvlbcvm3b8lg-mcpelauncher-client-1.5.3-qt6.drv
error: 1 dependencies of derivation '/nix/store/z0g843rs0apgiamfbcsk7bng7chrn5wp-mcpelauncher-ui-qt-1.5.3-qt6.drv' failed to build`
