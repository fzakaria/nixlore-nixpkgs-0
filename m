From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.oref_alert: 4.1.1 -> 6.14.0
Date: Thu, 26 Mar 2026 18:42:17 +0000
Message-ID: <501935.c4137361587@nixpkgs.nixlore.dev>
In-Reply-To: <501935@nixpkgs.nixlore.dev>
References: <501935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501935#issuecomment-4137361587
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, no, but I see this error in some tests:
> 
> ```
> python3.14-amitfin-oref_alert> >           pytest.fail(f"Disallowed {record.levelname} log: {message}")
> python3.14-amitfin-oref_alert> E           Failed: Disallowed ERROR log: Error during setup of component frontend: No module named 'hass_frontend'
> python3.14-amitfin-oref_alert>
> python3.14-amitfin-oref_alert> tests/conftest.py:81: Failed
> ```
`home-assistant-frontend` was missing from the check inputs.
