From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: add update script
Date: Sat, 31 Jan 2026 18:32:08 +0000
Message-ID: <483655.r3733221513@nixpkgs.nixlore.dev>
In-Reply-To: <483655@nixpkgs.nixlore.dev>
References: <483655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483655#pullrequestreview-3733221513
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added a couple comments that would make this work with stable releases and unstable RC releases. I don't know if the preference is to keep this on stable, but I saw previous commits where this was on an RC release. These changes would keep it on the latest regardless, if that's the direction we'd want this to go.

Edit; tested hardcoding an RC release as the `new_version` locally (1.21.6-rc.1) to prove that the `branch` logic I put above works

Otherwise, this is fine for a pure stable release cycle!
