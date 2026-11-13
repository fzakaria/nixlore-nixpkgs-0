From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-container: 0.17 -> 1.0.1
Date: Fri, 13 Nov 2026 08:57:41 +0000
Message-ID: <583029.c6848515032@nixpkgs.nixlore.dev>
In-Reply-To: <583029@nixpkgs.nixlore.dev>
References: <583029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583029#issuecomment-6848515032
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had been holding off for a few reasons:
- I wanted to do more testing (now done)
- I had planned to write release notes, which is important because it's a breaking change. However, if I do nothing, it should get the release notes from the Releases page, which is probably ok.
- I was undecided about whether I should call it a security fix release. I'm leaning towards no, because it has the same by-design security vulnerability as systemd-nspawn. The main benefit of a security label would be it would help inform naive users, but the breaking change and release notes will also serve that purpose.
- I was surprised that this PR was automatically generated, since I hadn't added r-ryantm as a maintainer, and I wanted to understand the mechanism. I haven't had time to look into it yet. I'm sure there's a simple rule I didn't know about and is easily googleable.
- 
As far as I'm concerned, none of these should continue to hold up this PR. 
@msgilligan @yzhou216 What's the next step?
