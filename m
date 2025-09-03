From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renovate
Date: Wed, 03 Sep 2025 20:18:12 +0000
Message-ID: <439811.c3250644502@nixpkgs.nixlore.dev>
In-Reply-To: <439811@nixpkgs.nixlore.dev>
References: <439811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439811#issuecomment-3250644502
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK there are no plan to revert anything since there hasn't been any breaking change reported to Node.js. ~Looking at the stack trace, it seems unlikely it's coming from a change on the Node.js side.~ EDIT: I was wrong, it is related to the 22.18.0 version of Node.js as discussed in https://github.com/renovatebot/renovate/discussions/37321. That being said, it doesn't seem to have been reported to Node.js, and so I wouldn't expect any revert.
