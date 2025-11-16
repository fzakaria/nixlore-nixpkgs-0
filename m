From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 16 Nov 2025 23:14:32 +0000
Message-ID: <444721.c3539465374@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3539465374
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package `nodejs` is currently v22 (everywhere including staging), but upstream v24 became "active LTS" on 2025-10-28, see "https://nodejs.org/en/about/previous-releases" and "https://nodejs.org/en/blog/release/v24.11.0". We have that version in master, but as `nodejs_24` only, not as the default `nodejs`. I created a PR for bumping `nodejs` from 22 to 24, although I'm not a nodejs maintainer so maybe I missed something important. Thought I'd flag it here because if this is valid, it would be nice to have v24 as 25.11's default nodejs.

https://github.com/NixOS/nixpkgs/pull/462407

Update: a nodejs package maintainer chimed in on the pr and recommended punting to 26.05. Never mind :) 👍
