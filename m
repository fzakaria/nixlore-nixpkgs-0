From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_sunshine_2025.628.4510_=E2=86=92_2025.924.1?= =?utf-8?q?54138?=
Date: Sat, 25 Oct 2025 17:38:01 +0000
Message-ID: <445607.c3446951964@nixpkgs.nixlore.dev>
In-Reply-To: <445607@nixpkgs.nixlore.dev>
References: <445607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445607#issuecomment-3446951964
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
specialisation = {
    vfio.configuration = {
      imports = [
        ./vfio.nix
      ];
      services.ollama.enable = lib.mkForce false;
      services.sunshine.enable = lib.mkForce false;
    };
  };
}
```

does that interfere with sunshine?
