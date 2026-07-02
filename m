From: "lunrox-luna" <lunrox-luna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: "Can't open Firefox because a copy of Firefox is already open" error when running on MacOS Golden Gate Developer Beta 2+
Date: Thu, 02 Jul 2026 23:04:33 +0000
Message-ID: <535123.c4871166900@nixpkgs.nixlore.dev>
In-Reply-To: <535123@nixpkgs.nixlore.dev>
References: <535123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535123#issuecomment-4871166900
X-GitHub-Login: lunrox-luna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/485ad279-89c7-4042-bfa7-95987594db51

To test without home manager I added Firefox to environment system packages. When opened it opens profile manager, and trying to create a profile gives this error:

https://github.com/user-attachments/assets/3da0cc79-beca-482b-af3e-489f4117df06

If I put in my profile I created manually it just says my profile is missing.

Back to home manager for the console logging, which I have attached as a file. I searched for message type error with content Firefox. I will admit I don't really know what I am looking at here.

[firefox.log](https://github.com/user-attachments/files/29615854/firefox.log)

I have tested with both Firefox and firefox-esr, but yes I am just using Firefox normally. Same issue occurs.

Here is what my flake.lock says about nixpkgs:
```
  "nixpkgs": {
      "locked": {
        "lastModified": 1781577229,
        "narHash": "sha256-lrp67w8AulE9Ks53n27I45ADSzbOCn4H+CNW1Ck8B+8=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "567a49d1913ce81ac6e9582e3553dd90a955875f",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
The same issue persists on nixpkgs-unstable, I just use the nixos version as it seems to have more packages built.

Hopefully this is enough info? Sorry for the delay!
