From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] Possibility of using Libadapta for the Cinnamon desktop
Date: Fri, 12 Sep 2025 16:56:56 +0000
Message-ID: <442414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442414
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings; And excuse me for not following one of the issue formats, none quite fit what I wanted to write.

Currently, on NixOS *(unstable)*, the Cinnamon desktop is provided with a Linux Mint-like look and feel, and with a similar set of programs *(though uncomplete, but this should be opened in another issue)*.

However, when comparing with Linux Mint, I have noticed that GTK4 programs using Libadwaita look slightly more "off" than they do over on the latest version of Linux Mint.

### **`NixOS unstable`**
https://github.com/user-attachments/assets/d35b439f-1bf3-49f5-aedb-e86c3f78ac2f

### **`Linux Mint`**
https://github.com/user-attachments/assets/fb3e1e5d-6b23-4fca-a5f0-bbe326bfd5ca
&nbsp;

After reading some release notes and patch notes, I have learned that the Linux Mint team, if I understand correctly, uses their own patched version of Libadwaita, called "Libadapta". This is very neat for better integration, and seems to work out quite well.

I was wondering if it would be possible, for the Cinnamon desktop or for all, if we could perhaps have an option to replace Libadwaita on our systems with Libadapta. Something like `programs.libadwaita.packages = pkgs.libadapta;`, or something else entirely, this is all up for debate.

I do not know if this would be doable, viable, or if there would even be much demand for it (I suppose I would be the first one here); As such, I am throwing the idea out here in this **r**equest **f**or **c**omments, because I am interested in other's opinions and thoughts, and how (if we can) move forward with this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442414
