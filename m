From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryubing: general refactor and fixes
Date: Thu, 04 Jun 2026 08:18:01 +0000
Message-ID: <527708.r4426040918@nixpkgs.nixlore.dev>
In-Reply-To: <527708@nixpkgs.nixlore.dev>
References: <527708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527708#pullrequestreview-4426040918
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good :)
Small suggestions.

Is there anywhere we can check for the matching ffmpeg version?
It might be handy to have a prebuild check that can fail if they moved to v7 so we know to bump it ourselves. Thoughts?
