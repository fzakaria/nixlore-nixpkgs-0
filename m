From: "0david0mp" <0david0mp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clockenstein: init at 2.0.2
Date: Wed, 28 Oct 2026 12:03:58 +0000
Message-ID: <580024.c6468488580@nixpkgs.nixlore.dev>
In-Reply-To: <580024@nixpkgs.nixlore.dev>
References: <580024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580024#issuecomment-6468488580
X-GitHub-Login: 0david0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used gemini (as a chatbot, not an agent) for log auditing and help guiding the different phases hooks.

Known issues:
- Icons not working (should the packages `librsvg`,  `hicolor-icon-theme` be added to `buildInputs`?)
- I didn't tested the full functionality outside NixOS, might have missing features (calendars don't seem to send reminders or notify on event startup)


I'm tagging you as you are part of the cinnamon team:
@bobby285271 
@mkg20001 

any feedback is welcome :)
