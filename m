From: "sector1209" <sector1209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel.agent: Default service unit hardening interferes with Intel iGPU monitoring
Date: Thu, 09 Apr 2026 21:20:47 +0000
Message-ID: <508301.c4217592887@nixpkgs.nixlore.dev>
In-Reply-To: <508301@nixpkgs.nixlore.dev>
References: <508301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508301#issuecomment-4217592887
X-GitHub-Login: sector1209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good to me! As far as I can tell my minimal configuration from before would be reduced to:
```nix
{
  ...
}:

{

  services.beszel.agent = {
    environment = {
      GPU_COLLECTOR = "intel_gpu_top";
    };
  };

}
```
which is ideal 😃

Thanks so much for your quick work on this! How long do changes usually take to get merged?
