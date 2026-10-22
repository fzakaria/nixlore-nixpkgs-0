From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 12:32:33 +0000
Message-ID: <577286.c6340823655@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6340823655
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, good points. I've kept Sable 1 as `sable-unwrapped`/`sable` and added Sable 2 as new `sable-next-unwrapped`/`sable-next` packages instead, so nobody gets migrated without opting in. sable-desktop will build on `sable-next-unwrapped`.

On `config.json`: v2 keeps v1's key names (on purpose, so a deployment can carry its file over), and a `conf` override with a custom `homeserverList`/`defaultHomeserver` takes effect on the login page. Some v1-only keys no longer exist in v2, though: `hashRouter`, `elementCallUrl`, `productName`, `hideUsernamePasswordFields` and `themeCatalog*`.
