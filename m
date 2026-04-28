From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings.concatLines: call concatStringsSep directly
Date: Tue, 28 Apr 2026 18:54:23 +0000
Message-ID: <506077.c4338196462@nixpkgs.nixlore.dev>
In-Reply-To: <506077@nixpkgs.nixlore.dev>
References: <506077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506077#issuecomment-4338196462
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this seems like a breaking change for logic that depended on the empty response. 


EDIT: Apologies, I see it was already reverted.
