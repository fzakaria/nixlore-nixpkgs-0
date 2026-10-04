From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Sun, 04 Oct 2026 15:15:24 +0000
Message-ID: <532065.c5981468823@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065#issuecomment-5981468823
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfroche sorry you're caught in the middle of this, this might seem like a trivial change, but it's dealing with the aftermaths (specifically the interfaces) of the "cuda13 PR", a gigantic overhaul that we merged against a competing implementation without finishing the review, on the pinky promise to ourselves that this time (unlike the previous three or four times we merged similar changes without completing the review or breaking the changes apart) we'll finally slow down and catch up with the debt, which ofc nobody ever found the time for, and we now only have more stuff coming in

On 4 October 2026 15:04:08 UTC, Someone ***@***.***> wrote:
>SomeoneSerge left a comment (NixOS/nixpkgs#532065)
>
>Gaetan, you, Connor, and Yuriy are the primary direct reason I haven't had the time to review this or much of anything else, so please chill down.
>
>As for the "actionable comments" and stuff, you're probably referring to the piece recently merged by Philip, which is highly debatable, and which, for that matter, I'd have argued against.
>
>On 4 October 2026 14:59:57 UTC, "Gaétan Lepage" ***@***.***> wrote:
>>GaetanLepage left a comment (NixOS/nixpkgs#532065)
>>
>>Per [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#review-and-merge-conventions)
>>
>>> Comments on Pull Requests are considered non-blocking by default. Every blocking comment must be explicitly marked as such by using GitHub's "Request Changes" review type. A reviewer who submits a blocking review should be available for discussion and re-review. An abandoned review may be dismissed after reasonable time was given at the discretion of the merger.
>>
>>Also, I remember seeing committers making clear that comments should be actionable and not remain vague.
>>
>>So please, either provide actionable feedback in a reasonable amount of time or let us move forward.
>>
>
>
