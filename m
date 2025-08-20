From: "PedroMAdorno4" <PedroMAdorno4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Java game not finding dependencies
Date: Wed, 20 Aug 2025 02:49:51 +0000
Message-ID: <435154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435154
X-GitHub-Login: PedroMAdorno4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Java game I want to run (Mindustry). It is a .jar file, and the contributing page mentions using jdk17, so thats what I went with. However, after that, I keep getting standard libs missing errors, even though I specified them in my shell file.

Here is the output

https://github.com/user-attachments/assets/d636724b-bfa8-448d-bc59-f7e027d68276

Input

https://github.com/user-attachments/assets/af3375f8-fdf8-4838-8506-b3857bcc91c6

I  clearly specified the libs with nix-locate. What am I missing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435154
