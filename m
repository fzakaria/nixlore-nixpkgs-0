From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: resolved
Date: Mon, 09 Feb 2026 09:44:46 +0000
Message-ID: <488657.c3870609330@nixpkgs.nixlore.dev>
In-Reply-To: <488657@nixpkgs.nixlore.dev>
References: <488657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488657#issuecomment-3870609330
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New format would be:
```nix
  services.resolved.settings.Resolve = {
    DNSStubListener = true;
    LLMNR = false;
    DNSStubListenerExtra = "192.168.11.1";
  };

```
