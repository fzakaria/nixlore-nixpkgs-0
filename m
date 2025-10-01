From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.powercalc: init at 1.20.0
Date: Wed, 01 Oct 2025 14:56:49 +0000
Message-ID: <447189.c3356842316@nixpkgs.nixlore.dev>
In-Reply-To: <447189@nixpkgs.nixlore.dev>
References: <447189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447189#issuecomment-3356842316
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've squashed the commits. I tried adding unit tests based on other custom components with them but run into an error that I'm not sure how to resolve, sorry.
```
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:32: in <module>
    from tests.common import mock_area_registry
tests/common.py:3: in <module>
    import custom_components.test.light as test_light_platform
E   ModuleNotFoundError: No module named 'custom_components.test'
```
