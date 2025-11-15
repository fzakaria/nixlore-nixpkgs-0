From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 15 Nov 2025 13:26:44 +0000
Message-ID: <461881.c3536489323@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#issuecomment-3536489323
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/f86c1421-d6b9-4683-9443-d47bdd422e85

Fixed it up so it works on NixOS. Upstream will require a change on `launcher/Application.cpp` and `launcher/minecraft/MinecraftInstance.cpp` with the correct paths for the SO for the rest of Linux distributions
