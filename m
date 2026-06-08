From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Mon, 08 Jun 2026 21:20:41 +0000
Message-ID: <469580.c4653654866@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-4653654866
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still seems to be broken but I finally managed to upgrade Hibiscus and OpenJVerein without breaking anything immediately. I went back to a downloaded version of [Jameica 2.12.0](https://www.willuhn.de/products/jameica/download.php). Running it with zulu25: `nix-shell -p zulu25 --run "./app/jameica.sh -f '$PWD/data/'"` After that it was important to first update OpenJVerein from version 3 to 4, restart Jameica and only then update Hibiscus. If OpenJVerein does not update its database first, the Hibiscus plugin will crash. After that you can update both plugins to their latest versions. **Do not attempt to go back to the Nix version yet!** This will still break your setup.
