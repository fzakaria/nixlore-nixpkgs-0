From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add further default settings
Date: Fri, 11 Sep 2026 10:46:48 +0000
Message-ID: <552421.c5633297576@nixpkgs.nixlore.dev>
In-Reply-To: <552421@nixpkgs.nixlore.dev>
References: <552421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552421#issuecomment-5633297576
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin there are many configuration warnings and issues in our standard nextcloud config

https://github.com/user-attachments/assets/eb52f2ea-ce5c-42aa-8b6d-e596343a11f5

https://github.com/user-attachments/assets/a38085d3-0894-4ced-b6cc-56ad65b9112c

so this PR would address at least some of them. but of course without an upstream default, our default values would be arbitrary.

if you reject these changes, we could stick with just adjusting log_type.
