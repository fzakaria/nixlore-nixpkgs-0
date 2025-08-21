From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.commasemi-nvim: init at 2025-03-06
Date: Thu, 21 Aug 2025 19:19:04 +0000
Message-ID: <435518.c3211801963@nixpkgs.nixlore.dev>
In-Reply-To: <435518@nixpkgs.nixlore.dev>
References: <435518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435518#issuecomment-3211801963
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess I'm just tired of the nixpkgs-ci bot adding the `12. first-time contribution` label to all my repos because I'm not officially on the maintainers list. It would also be nice to be able to add the backport label
>
> Hm. That's interesting to hear. That's not the intended behaviour of that label. (cc @NixOS/nixpkgs-ci)
>
> We're using _GitHub's_ API which specifies the author's relationship to the repo:
>
> https://github.com/NixOS/nixpkgs/blob/1a08a8b3d3f727de1ebb1fd667be254e44a6331b/ci/github-script/labels.js#L59-L63

Thanks for pointing out this section of code, I've been looking around curious about seeing how the ci bot works and I didn't know this is where the repo was!

Also I had no clue you could embed a code block with a link like that, I hope that works for all markdown and isn't github specific.

> The same one that defines this tag:
>
> https://private-user-images.githubusercontent.com/5046562/480650798-4cd05086-b644-4002-a99e-8cc27188befb.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTU4MDM4MTUsIm5iZiI6MTc1NTgwMzUxNSwicGF0aCI6Ii81MDQ2NTYyLzQ4MDY1MDc5OC00Y2QwNTA4Ni1iNjQ0LTQwMDItYTk5ZS04Y2MyNzE4OGJlZmIucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQVZDT0RZTFNBNTNQUUs0WkElMkYyMDI1MDgyMSUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyNTA4MjFUMTkxMTU1WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9ZWNjOWUzMmFhNDYzYTNhYTA2M2Y5YTgwMTZkZDg2ODUwOGJjYThkNDZmMWJhMDQzZTdkYjA2N2IwYWYwY2RlMCZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QifQ.RiZOEawrIgXzt6rJhfLfW-hqTN_nNdF1BxtKed7m-bQ

I don't see that First Time Contributor tag on this PR, but that's probably because I'm logged into my account.

> My understanding is that once you've landed a commit on our default branch (`master`) GitHub should stop considering you a "first time" contributor.
>
> I see you (so far) have one [PR merged into master](https://github.com/NixOS/nixpkgs/issues?q=sort%3Aupdated-desc%20is%3Apr%20state%3Aclosed%20is%3Amerged%20author%3Agignsky%20base%3Amaster) (#433412, which was merged 2025-08-13; congrats btw). _This_ PR was opened 2025-08-21 so I'd expect GitHub to know the other was merged...

Thanks, there are more to come!
