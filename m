From: "KintaraVault" <KintaraVault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-music: 5.63.1 -> 5.116.3
Date: Wed, 26 Aug 2026 06:45:47 +0000
Message-ID: <556576.c5421622730@nixpkgs.nixlore.dev>
In-Reply-To: <556576@nixpkgs.nixlore.dev>
References: <556576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556576#issuecomment-5421622730
X-GitHub-Login: KintaraVault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ein-shved
The app has a built-in option to minimize animations and visual effects. You can change the tray icon by repacking the asar file, and in your Nix configuration, you can prevent it from resetting on updates using a package override
https://github.com/user-attachments/assets/0799407c-0b14-4a2b-8118-4e43873c4119
https://github.com/user-attachments/assets/e1a400e4-ccd6-44c4-a28d-d6b9961ea7ca
