From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soju: enable structuredAttrs
Date: Wed, 11 Nov 2026 11:18:11 +0000
Message-ID: <586663.c6794397990@nixpkgs.nixlore.dev>
In-Reply-To: <586663@nixpkgs.nixlore.dev>
References: <586663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586663#issuecomment-6794397990
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be a sandbox issue, should be unrelated to the changes in this PR. I tried `__darwinAllowLocalNetworking = true`, but that wasn't enough.

If this is the case, then the relevant test cases should be skipped/disabled rather than disabling the sandbox IMO.
