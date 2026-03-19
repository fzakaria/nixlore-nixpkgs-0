From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog: tracking issue
Date: Thu, 19 Mar 2026 17:06:42 +0000
Message-ID: <499333.c4091773558@nixpkgs.nixlore.dev>
In-Reply-To: <499333@nixpkgs.nixlore.dev>
References: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333#issuecomment-4091773558
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

summary the discussion: 

- We drop 6.0, 6.1 before 26.05
- 26.05 should ship with 7.0, because 6.3 will be dropped during the 26.05 lifetime
- We stop versioning (and move to pkgs/byname) 
- pkgs.graylog will point to the current supported release
- Graylog-module should be refactored to support RFC42 and support password outside store
- Need an entry in release notes

Some questions: 
- How to warn users in 25.11 (will entry in RN be enough?, meta.problems are not available on in 25.11) 
- Plugins have to be dropped, but the implementation should stay in the module.  

@Eveeifyeve @adamcstephens,  am I right?  @bbenno @eetwas - comments? 

If not, I'll update the tasks and prepare the PR to review early next week.
