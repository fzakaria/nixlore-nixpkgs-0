From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Sat, 11 Oct 2025 19:08:05 +0000
Message-ID: <451068.c3393597791@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#issuecomment-3393597791
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you see something else that the module should do?

The upstream module includes the following too:
```nix
{
    virtualisation.libvirtd.enable = true;
}
```

Though I haven't tested if its *really* needed.
