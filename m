From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Thu, 29 Jan 2026 13:29:52 +0000
Message-ID: <483584.c3817706692@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3817706692
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > `strictflexarrays3`
> > 
> > 
> > Just starting a build with this disabled now.
> 
> Tried both, disabling `strictflexarrays3` or `strictflexarrays1` seemed to not work for me when building `swiftPackages.swift-unwrapped`.

So not a hardening issue at all? I would say it could be caused of how we bootstrap swift (we are not doing, but something upsteam is doing issue).

EDIT: would it be best as of right now me (as a helping hand) and @reckenrode, to wait for swift 6 which we are working on, but [mark swift broken in the meantime](https://github.com/NixOS/nixpkgs/pull/484305)?
