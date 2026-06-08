From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: no local dashboard
Date: Mon, 08 Jun 2026 09:05:04 +0000
Message-ID: <527521.c4647050762@nixpkgs.nixlore.dev>
In-Reply-To: <527521@nixpkgs.nixlore.dev>
References: <527521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527521#issuecomment-4647050762
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi Ok that makes sense, but I just noticed that the nixpkgs build + the copied dashboard still talks to netdata cloud. So basically there's no functional difference besides shipping the dashboard?

In that case, can't we make `withCloudUI` take the nixpkgs build and copy the dashboard?
