From: "JackDanna" <JackDanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fable: enable on Darwin
Date: Sat, 06 Jun 2026 15:49:28 +0000
Message-ID: <510424.c4639527352@nixpkgs.nixlore.dev>
In-Reply-To: <510424@nixpkgs.nixlore.dev>
References: <510424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510424#issuecomment-4639527352
X-GitHub-Login: JackDanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin 
@mdarocha 

The OfBorg Darwin checks for fable have been queued since Apr 17 and look stuck. Linux builds and eval passed, and this only enables Darwin for fable. Would a committer be comfortable merging, or should we retrigger OfBorg? Thanks, in advance.

@ofborg build fable fable.passthru.tests
