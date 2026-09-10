From: "mrsinham" <mrsinham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: fix fd leaks in the Wayland wl-clipboard backend
Date: Thu, 10 Sep 2026 18:42:59 +0000
Message-ID: <557418.c5623713978@nixpkgs.nixlore.dev>
In-Reply-To: <557418@nixpkgs.nixlore.dev>
References: <557418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557418#issuecomment-5623713978
X-GitHub-Login: mrsinham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might be wrong, but did you use a LLM to reply? I'm not gonna raise too much of a fuss, as I too utilize LLMs, but I feel given me, @flacks and @sithlord48 spent time out of our day to apply manual reasoning and organic feedback, it's not very nice to have a response written by a LLM. It doesn't feel that there's a human driving this PR.
> 
> I suppose we could merge this and drop the patches when v1.27 lands, but I'd like a note in the `patches` list to remind maintainers.
> 
> Again, no disrespect meant, but having a LLM manage what seems to be the lifecycle of the MR doesn't present itself as very respectful, given our organic responses, and the time it takes to manually review your PR.

I used it to answer, true. But I reviewed myself every comment since you posted at the beginning, I asked then claude many questions about what you were saying because simply I don't have the same level of expertise as you on this subject. I am a programmer but not on this subject  and not in C++.  It fetched the right PR on Hyrpland, inserted it at the right place and transcribed my ideas as a comprehensive answer and verified my assumptions on what you said. 

I am sorry that you found it lacking of respect, I won't do it anymore on this thread. But I think this is important to not making you lose time because I alone, don't have enough expertise to understand and answer properly to you. I asked claude to be sure of what you said, I understood the point of all contributors that the issue is more on the deskflow side but considering that they trashed the interface without bothering about the ones that uses hyprland or anything that doesn't support org.freedesktop.portal.RemoteDesktop, it was difficult for me to formulate an elegant answer with my current level of english and limited understanding of the point.

In summary:
- I need deskflow 
- I use Hyprland
- C/P doesn't work properly with it because of a leak of file descriptor in 1.26
- I asked claude to fix it
- It works
- I asked claude if it is interesting to share the fix with the community, it says that it could be a problem because of the 1.27 and the fact that it fixes 1.26 by patching outside of the tool
- I tried anyway
- You raised good point with your comments
- I tried with claude to defend it with some points, using the LLM not to be stupid in my answer
- I didn't want to be irrespectful

You have my excuses but I think my answer, even written with llm, reflected what I wanted to say.

PS: no llm inside this comment, promised.
