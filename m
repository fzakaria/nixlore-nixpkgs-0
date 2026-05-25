From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: add .patch files for user limit and banner removal
Date: Mon, 25 May 2026 02:40:22 +0000
Message-ID: <522925.c4531099462@nixpkgs.nixlore.dev>
In-Reply-To: <522925@nixpkgs.nixlore.dev>
References: <522925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522925#issuecomment-4531099462
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fsagbuya While I agree with these changes in principle, I pinged the @NixOS/nixpkgs-core team on Discourse with a message the other day asking them to weigh in to see if this affects the effective licensing of Mattermost in nixpkgs.

See this wording:

https://github.com/mattermost/mattermost/blob/b0d2f83620e0f02dfb7818f837d278234fbdc087/LICENSE.txt#L17

```
We promise that we will not enforce the copyleft provisions in AGPL v3.0 against you if your application (a) does not
link to the Mattermost Platform directly, but exclusively uses the Mattermost Admin Tools and Configuration Files, and
(b) you have not modified, added to or adapted the source code of Mattermost in a way that results in the creation of
a “modified version” or “work based on” Mattermost as these terms are defined in the AGPL v3.0 license.
```

Pinged them here too to provide more of a public paper trail and hopefully get others to weigh in.
