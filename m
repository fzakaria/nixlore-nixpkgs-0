From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.7.8 -> 0.7.9
Date: Thu, 30 Oct 2025 14:18:21 +0000
Message-ID: <456966.c3468258923@nixpkgs.nixlore.dev>
In-Reply-To: <456966@nixpkgs.nixlore.dev>
References: <456966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456966#issuecomment-3468258923
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, just in the last hour after furiously wrestling with npm I managed to get 0.8.0 to work. The npm dep fix is quite weird, but it's working now. Will submit another PR shortly.

That's fantastic, I was stumped and just gave up.

I think the project upstream needs a bit of tweaking to use npm workspaces properly TBH.

---

Once the PR is up I'll pull it in to test locally.
I was having issues on current uploading images (with resize config set) since it tried to put them in `/nix/store/xyz-librechat-0.7.8/lib/node_modules/LibreChat/client/public/images` so I'll check if that's changed.
`api/server/controllers/AskController.js` which was raising the error is completely gone now so it might be fine in `0.8.0`
