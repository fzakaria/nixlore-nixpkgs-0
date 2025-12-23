From: "eylem451" <eylem451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Tue, 23 Dec 2025 12:52:43 +0000
Message-ID: <469580.c3686542400@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3686542400
X-GitHub-Login: eylem451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just wanted to let you know that i have the same issue regarding to switch to H2 database and something was missing for that. i also tried to figure out how to disable the use of H2 and use the same format as in 2.10. 

in the end i made a backup and followed few guides where i have imported my data to mariadb and used this to connect. it worked but now all auto update of databases during signout stops working and i dont want to maintain mariadb for that use case. 

so i am also stuck and switch back my nixos generation for the banking. unfortunately i am not able to solve the issue due to my limited knowledge with nix with this one jameica/hibiscus package.
