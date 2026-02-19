From: "LeFaucheur0769" <LeFaucheur0769@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wpsoffice: Fails to launch on x86_64-linux
Date: Thu, 19 Feb 2026 14:51:56 +0000
Message-ID: <492118.c3927780716@nixpkgs.nixlore.dev>
In-Reply-To: <492118@nixpkgs.nixlore.dev>
References: <492118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492118#issuecomment-3927780716
X-GitHub-Login: LeFaucheur0769
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't know if it can help but i also got the following errors with running the direct binaries : 

```
~/.config/Kingsoft 
❯ qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

terminating with uncaught foreign exception
s steam-run /nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/wps
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

/nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/transerr: /nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/lib/libxml2.so.2: no version information available (required by /nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/libQt5WebKit.so.5)
/nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/transerr: /nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/lib/libxml2.so.2: no version information available (required by /nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/libQt5WebKit.so.5)
/nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/transerr: /nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/lib/libxml2.so.2: no version information available (required by /nix/store/79zjjqll6prz28j3lbm0m6hfkms86x8w-wpsoffice-11.1.0.11723/opt/kingsoft/wps-office/office6/libQt5WebKit.so.5)

~/.config/Kingsoft 
❯ qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

terminating with uncaught foreign exception
```
