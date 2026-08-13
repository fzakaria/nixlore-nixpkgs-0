From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanoemoji: 0.15.9 -> 0.16.0
Date: Thu, 13 Aug 2026 16:13:46 +0000
Message-ID: <551514.c5283221376@nixpkgs.nixlore.dev>
In-Reply-To: <551514@nixpkgs.nixlore.dev>
References: <551514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551514#issuecomment-5283221376
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous rev:
```console
❯ gh api "repos/googlefonts/nanoemoji/activity?ref=refs/tags/v0.16.0" --jq '.[] | {ts:.timestamp, type:.activity_type, ref:.ref, before:.before, after:.after, actor:.actor.login}'
{
  "actor": "anthrotype",
  "after": "0000000000000000000000000000000000000000",
  "before": "390d3eca7940d0ed431d9327abdb8e123a0a8757",
  "ref": "refs/tags/v0.16.0",
  "ts": "2026-08-11T10:42:23Z",
  "type": "branch_deletion"
}
```
