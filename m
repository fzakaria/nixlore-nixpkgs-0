From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.17.2 -> 0.18.2
Date: Thu, 09 Oct 2025 15:09:19 +0000
Message-ID: <450178.r3319432547@nixpkgs.nixlore.dev>
In-Reply-To: <450178@nixpkgs.nixlore.dev>
References: <450178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450178#pullrequestreview-3319432547
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've tested the exe locally, got an OAuth exception loading in my existing token. The same thing happens when following the OAUth login flow to generate a new token.
```
Unhanded Exception
Invalid new token in OAuth2MessageFactory
```
Screenshot

https://github.com/user-attachments/assets/3d7afdaf-3d43-4607-8450-57a603ea5f2b

It also hung when attempting to close the window, a `Ctrl+C` interrupt was also ignored, so I needed to kill the process.

Both of these are issues I've seen in the past, so not related to this update.

After the above issues, re-launching the app worked as normal and my login token was recognized. Therefore, I'm happy the exe is working as expected.

R_ryantm has already built `nexusmods-app.tests` and run a nixpkgs-review, so LGTM.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
