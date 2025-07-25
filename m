From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: accept originUrls following rfc8252
Date: Fri, 25 Jul 2025 03:57:15 +0000
Message-ID: <428204.c3116303959@nixpkgs.nixlore.dev>
In-Reply-To: <428204@nixpkgs.nixlore.dev>
References: <428204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428204#issuecomment-3116303959
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a bit more context here: beyond the NixOS module, everything accepts this `prefix:/path` syntax just fine in the chain. With this patch applied:

```
❯ kanidm system oauth2 get kitchenowl
// ...
oauth2_rs_origin: kitchenowl:/signin/redirect
oauth2_rs_origin: https://kitchen.redacted/signin/redirect
oauth2_rs_origin: kitchenowl:///signin/redirect
```
