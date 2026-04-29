From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 10:46:21 +0000
Message-ID: <514587.c4342980010@nixpkgs.nixlore.dev>
In-Reply-To: <514587@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#issuecomment-4342980010
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all,

I fear that this policy is still too permissive. I see the effort put into guardrails to guide LLM users to use their tools responsibly, but am scared that this will still encourage a flood of low effort contributions. 

As you say, we `are fundamentally bottlenecked on manual review`. I am not enthusiastic about reviewing code that could be AI generated. I do not want to spend my time explaining why something fails, and how it can be fixed, to someone who will just pass it along to their chatbot. I do not think that allowing LLM generated content, even clearly labled, will help the burden of manual reviewers. 

I believe automated, deterministic, auditable tools fundamentally differ from LLMs. While I agree that holding them to _at least_ the same standards is a good starting point, I believe they should be held to a much stricter one - if allowed at all. 

That said, I appreciate that a stance is being taken. Thank you for your transparency and request for feedback.
