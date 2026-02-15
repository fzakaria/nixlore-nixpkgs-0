From: "Librist-org" <Librist-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printer driver: accessible only via CUPS web interface and not via Gnome settings
Date: Sun, 15 Feb 2026 19:27:41 +0000
Message-ID: <490798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490798
X-GitHub-Login: Librist-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using NixOS 25.11 latest update / Gnome 49 / CUPS 2.4.16

My printer works very well using IPP Everywhere.

But from the Gnome settings, when I add my printer or change the driver ("_Select from Database..._"), if I choose "Generic IPP Everywhere Printer" it doesn't work (no printing).

However, from the CUPS web interface, http://localhost:631/, I have an additional option, "**IPP Everywhere™**" The superscript TM seems important because only this driver works.

In the end, my printer works, but I am reporting this issue because I don't think this is the expected behavior. It doesn't seem normal for an option to appear on one side and not on the other. Especially since it seems more natural to install the printer from the Gnome settings, and this interface is more user-friendly...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490798
