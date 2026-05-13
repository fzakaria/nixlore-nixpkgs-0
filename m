From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add zapp
Date: Wed, 13 May 2026 06:40:09 +0000
Message-ID: <515143.r4278970657@nixpkgs.nixlore.dev>
In-Reply-To: <515143@nixpkgs.nixlore.dev>
References: <515143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515143#pullrequestreview-4278970657
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating. In its current state it'll fail on darwin as it doesn't have udev. In addition, I'd recommend to use udev directly instead of systemdLibs to make the intent clearer (currently udev is an alias for systemdLibs but that could change in the future).
