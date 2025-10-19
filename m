From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Sun, 19 Oct 2025 21:09:47 +0000
Message-ID: <451068.c3419960855@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#issuecomment-3419960855
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can try the `--subpackage` option of nix-update here to avoid having to chain multiple updaters
```
nix-update-script {
  extraArgs = [
    "--subpackage"
    "guest-server"
  ];
}
