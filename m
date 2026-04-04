From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI rebuild guard should use a blocking review
Date: Sat, 04 Apr 2026 15:25:23 +0000
Message-ID: <506642.c4187272607@nixpkgs.nixlore.dev>
In-Reply-To: <506642@nixpkgs.nixlore.dev>
References: <506642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506642#issuecomment-4187272607
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with Emily, and actually implemented it this way to start! The problem is the case in which multiple blocking reviews are present from the automation, see https://github.com/NixOS/nixpkgs/pull/483828#issuecomment-3802075896.

I do think it's a good idea though. Maybe I'll try inventing additional bot users - one for each workflow - as Philip suggested in https://github.com/NixOS/nixpkgs/pull/483828#issuecomment-3802122225.
