From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyproxy: support multiple listen addresses
Date: Wed, 15 Oct 2025 14:42:49 +0000
Message-ID: <452235.c3406812754@nixpkgs.nixlore.dev>
In-Reply-To: <452235@nixpkgs.nixlore.dev>
References: <452235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452235#issuecomment-3406812754
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, because of `listsAsDuplicateKeys = true;` the following line:

https://github.com/NixOS/nixpkgs/blob/32aaee3196f6b10d31366d1ceaaf6554ab5384a0/nixos/modules/services/networking/tinyproxy.nix#L28-L33

The test's config file `/nix/store/0f9jf24smdjinlfx2slygf382rax9yra-tinyproxy.conf` looks like this:

```

Listen 127.0.0.1
Listen ::1
Port 8080
```
