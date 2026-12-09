From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Wed, 09 Dec 2026 06:36:40 +0000
Message-ID: <552103.c7542681510@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7542681510
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Plan: 4 updates, 6 reconciles (17 objects)
> ✓ Updated Enterprise (1 object)
> ✓ Updated Http (1 object)
> ✓ Updated MtaSts (1 object)
> ✓ Reconciled Tenant (2 objects)
> ✓ Reconciled AcmeProvider (4 objects)
> ✓ Reconciled DnsServer (2 objects)
> ✗ Reconcile Domain failed: Domain: create failed for `domain-domain-one.test` (operation #7): Invalid reference (invalidForeignKey)
>     DnsServer with id jsn9012tleaa is not assigned to the same tenant as this object.
>     Object:     DnsServer jsn9012tleaa (plan reference #dns-hetzner-domain-one.test)
> Done: 3 updated, 8 created, 1 failed
> error: Domain: create failed for `domain-domain-one.test` (operation #7): Invalid reference (invalidForeignKey)
>     DnsServer with id jsn9012tleaa is not assigned to the same tenant as this object.
>     Object:     DnsServer jsn9012tleaa (plan reference #dns-hetzner-domain-one.test)
> ```

hrmrmmmm.. are your `memberTenantId`s set up correctly? afaik you *have* to reference the tenant on every object inside it
