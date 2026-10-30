From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: use system aws-lc
Date: Fri, 30 Oct 2026 02:17:07 +0000
Message-ID: <580571.r5707345565@nixpkgs.nixlore.dev>
In-Reply-To: <580571@nixpkgs.nixlore.dev>
References: <580571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580571#pullrequestreview-5707345565
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

most passthru tests pass, but there are new unit tests in the checkPhase to ignore that attempt to access the web. Doesn't effect the build output.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
