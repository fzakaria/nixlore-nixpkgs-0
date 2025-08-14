From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix systemdLibs dependency
Date: Thu, 14 Aug 2025 14:18:45 +0000
Message-ID: <433641.c3188629350@nixpkgs.nixlore.dev>
In-Reply-To: <433641@nixpkgs.nixlore.dev>
References: <433641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433641#issuecomment-3188629350
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before patch:
```
aaron@framework ~/nixpkgs (master)> nix path-info -Sh .#php
/nix/store/s4kv9bzqawhqcyjg9xm2hji3jap6d6kd-php-with-extensions-8.4.11   357.0 MiB
```

after patch:
```
aaron@framework ~/nixpkgs (master)> nix path-info -Sh .#php
/nix/store/dh375svy6ycjlir3xqg7nwvrzkq9s7v3-php-with-extensions-8.4.11   251.8 MiB
```

@vog our friends running `php` outside of nixos thank you for your service :saluting_face:
