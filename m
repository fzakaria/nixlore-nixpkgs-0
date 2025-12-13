From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bikeshed: 7.0.0 -> 7.0.5
Date: Sat, 13 Dec 2025 12:33:46 +0000
Message-ID: <470404.r3574363636@nixpkgs.nixlore.dev>
In-Reply-To: <470404@nixpkgs.nixlore.dev>
References: <470404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470404#pullrequestreview-3574363636
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it with nixpkgs-review then ran 'bikeshed --version', the output is:
```
bikeshed --version
/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13: No module named pip
ERROR: Broken or incomplete manual installation.

Run "pip3 install -r /nix/store/379r3s1h109rc99rg4wkng46fw3rwpg2-bikeshed-7.0.4/lib/python3.13/site-packages/requirements.txt" to complete installation
Meanwhile, attempting to run Bikeshed anyway...
7.0.4
```

In fact any other command is prefixed with the error "Broken or incomplete manual installation"
