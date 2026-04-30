From: "lumi-me-not" <lumi-me-not@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Thu, 30 Apr 2026 10:29:48 +0000
Message-ID: <514587.rc3167271117@nixpkgs.nixlore.dev>
In-Reply-To: <514587.rc3164150206@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev> <514587.rc3164150206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#discussion_r3167271117
X-GitHub-Login: lumi-me-not
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -888,3 +888,74 @@ As mentioned previously, it is unfortunately perfectly normal for a PR to sit ar
>  
>  Please don't blow up situations where progress is happening but is merely not going fast enough for your tastes.
>  Honking in a traffic jam will not make you go any faster.
> +
> +# Automation/AI policy

> The status quo is that LLM-generated contributions are already being let in to Nixpkgs, silently, with no attribution, because there are (with the exception of the code of conduct) zero rules governing their use.

There not being any rules should mean erring on the side of caution and banning them, in my opinion. Though, I do get what you're saying.

> That's why we want to start with a more scoped policy that we hope will be broadly acceptable.

I fear that this policy will provide legitimacy to anyone trying to get GenAI outputs into nixpkgs, and that after it is accepted, there will be much less of a rush to get a proper policy in place.

> (And there are also other unintended consequences to consider, like people maybe being more likely to use LLMs unattributed with such a policy.)

Yes, they could try to sneak GenAI contributions in, but I don't think this should change the stances of the project. This technology is unethical and I feel it is important to make a stand against it.

Enforcement can be done in obvious cases. Having a stance against it will at least make people know that GenAI is unacceptable, and that is the most important thing, to me.

I feel https://cyrneko.eu/ai-policy.html has good ideas regarding enforcement:
> These policy discussions always sound a bit like those in tournaments or speedrunning communities around rules.
> 
> There, a lot of the same problems crop up in regards to cheating, just that here we're not talking about "cheating" in the traditional sense of course.
> 
> They usually handle it pretty simply:
> 
>  -  There is a team that checks anything submitted against the rules
>  -  If someone is found to violate the rules, it gets escalated and becomes a discussion with rulemakers and such
>  -  If the person is found to have cheated, they are banned from competing.
> 
> This applies pretty nicely to software projects as well, of course substituting some of the terminology for fitting ones for software development.
>
> If someone lies about the use of AI, or license compatibility despite set-in-stone clear policy around such things, they should be banned from contributing. Either permanently or temporarily.
>
> Just like with cheaters in games, sometimes someone will make it through successfully. But, more often than not, these people eventually also get exposed, and then swiftly banned from competing.
