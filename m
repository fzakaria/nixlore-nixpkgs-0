From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: init at 0.175.0
Date: Tue, 02 Sep 2025 11:22:21 +0000
Message-ID: <439443.rc2315782983@nixpkgs.nixlore.dev>
In-Reply-To: <439443.patch.20f113f1b194@nixpkgs.nixlore.dev>
References: <439443@nixpkgs.nixlore.dev> <439443.patch.20f113f1b194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439443#discussion_r2315782983
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
> @@ -0,0 +1,381 @@
> [...]
> +    "test_llm_emits_stream_chunk_events"
> +    "test_tools_emits_error_events"
> +    "test_crew_emits_end_task_event"
> +    "test_stream_llm_emits_event_with_task_and_agent_info"
> +    "test_llm_no_stream_chunks_when_streaming_disabled"
> +    "test_llm_emits_event_with_task_and_agent_info"
> +
> +    # Tests qdrant

Please, provide the actual reason why these tests are failing ("require internet", "require unpackaged foo", etc.)
