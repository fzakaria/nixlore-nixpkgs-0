From: "kalyanoliveira" <kalyanoliveira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Wed, 24 Dec 2025 04:07:29 +0000
Message-ID: <433058.c3688598549@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3688598549
X-GitHub-Login: kalyanoliveira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue somehow related to the fact that I cannot currently set `capture=kms` and see its effect in the configuration file? Is the entire `services.sunshine.settings` option broken?

```
nix-repl> :p config.services.sunshine
{
  applications = {
    apps = [ ];
    env = { };
  };
  autoStart = true;
  capSysAdmin = true;
  enable = true;
  openFirewall = false;
  package = «derivation /nix/store/lpz1mw0al4hmd7n4h2qslk5vw7fv34h4-sunshine-2025.924.154138.drv»;
  settings = {
    capture = "kms";
    port = 47989;
  };
}



[username@hostname:~]$ cat .config/sunshine/sunshine.conf 

[username@hostname:~]$ 
```
