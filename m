From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 12.4.0 -> 12.6.0
Date: Wed, 12 Aug 2026 16:39:07 +0000
Message-ID: <551141.c5269658377@nixpkgs.nixlore.dev>
In-Reply-To: <551141@nixpkgs.nixlore.dev>
References: <551141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551141#issuecomment-5269658377
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For cross-referencing, the update refers to the following CVEs:

```
 .../libvirt $ git log --format="%s%n%b%n%n---%n%n" --regexp-ignore-case  --grep='CVE-202'  v12.4.0..v12.6.0 | grep -i cve | sed -Ee 's/^.*(CVE-[0-9]+-[0-9]+).*$/\1/' | sort -u
CVE-2025-13193
CVE-2026-15268
CVE-2026-61477
CVE-2026-61478
CVE-2026-63622
CVE-2026-63623
```


The following references were for fixes:

 - CVE-2026-15268 (unpublished, [f74495c7a157618e3df6fa61079678084c4cc685](https://gitlab.com/libvirt/libvirt/-/commit/f74495c7a157618e3df6fa61079678084c4cc685))
 - CVE-2026-61477
 - CVE-2026-61478 (unpublished, [68da70aae766c6271b8d3b466374d3cc7d1a8afb](https://gitlab.com/libvirt/libvirt/-/commit/68da70aae766c6271b8d3b466374d3cc7d1a8afb))
 - CVE-2026-63622
 - CVE-2026-63623
