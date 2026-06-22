From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix default MySQL/Percona Server insecure authentication
Date: Mon, 22 Jun 2026 17:05:22 +0000
Message-ID: <534254.c4770859870@nixpkgs.nixlore.dev>
In-Reply-To: <534254@nixpkgs.nixlore.dev>
References: <534254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534254#issuecomment-4770859870
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix run .#nixosTests.mysql-secure-root.can-be-insecure.mysql84.driver
nix run .#nixosTests.mysql-secure-root.secure-by-default.mysql84.driver
```
https://github.com/user-attachments/assets/66bc9e87-0457-4e31-9022-a6187e4ac18b
https://github.com/user-attachments/assets/0b1ba6d9-339e-4af7-afbe-e7f08bcc9ba4
