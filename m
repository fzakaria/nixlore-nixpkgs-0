From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipass: init at 2026.09.0
Date: Mon, 14 Sep 2026 01:05:03 +0000
Message-ID: <562875.c5657615005@nixpkgs.nixlore.dev>
In-Reply-To: <562875@nixpkgs.nixlore.dev>
References: <562875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562875#issuecomment-5657615005
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haha got distracted and [sniped](https://github.com/arcayr/nixpkgs/commit/2a62bbbb04a49fa53a95fde02b7800e22a1a0426). thanks stardew valley.

the theming issue above doesn't happen to me if i build yours, same as mine. are you doing wonky stuff with your qt themes?

yours:

https://github.com/user-attachments/assets/d791087b-1401-4bec-82a1-1ba1ee96e0fc

---

mine:

https://github.com/user-attachments/assets/b61168e1-3469-44bb-9e73-2acf06d7240c

---

the flatpak (light mode because it's in flatpak and won't be picking up themes):

https://github.com/user-attachments/assets/a0744ce0-09eb-4d79-adfc-704bb2993d28

---

i think `mainProgram` will need to be `ChiPass`, not `chipass`, for this. the compiled binaries are as such (`nix run .#chipass` here will fail - check the `result` dir).

everything else works by my eye. i'm not super pumped about the firefox bridge thing (i don't really like it in keepassxc either ... weird crossover of concerns), but that's a minor thing.
