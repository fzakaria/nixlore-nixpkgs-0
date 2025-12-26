From: "Dvd-Znf" <Dvd-Znf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rendercv: 2.2 -> 2.6
Date: Fri, 26 Dec 2025 16:51:05 +0000
Message-ID: <469691.c3693103336@nixpkgs.nixlore.dev>
In-Reply-To: <469691@nixpkgs.nixlore.dev>
References: <469691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469691#issuecomment-3693103336
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469691`
Commit: [`54a5399586d2a5ef42ea0eaee39daf0634af9f39`](https://github.com/NixOS/nixpkgs/commit/54a5399586d2a5ef42ea0eaee39daf0634af9f39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54a5399586d2a5ef42ea0eaee39daf0634af9f39..pull/469691/head))
Merge: [`91675ba23494e5d9ef26c369f86d42a2cf43aec0`](https://github.com/NixOS/nixpkgs/commit/91675ba23494e5d9ef26c369f86d42a2cf43aec0)

Logs: https://github.com/Dvd-Znf/nixpkgs-review-gha/actions/runs/20525863508

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.rendercv-fonts
- python312Packages.rendercv-fonts.dist
- python313Packages.rendercv-fonts
- python313Packages.rendercv-fonts.dist
- rendercv
- rendercv.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.rendercv-fonts
- python312Packages.rendercv-fonts.dist
- python313Packages.rendercv-fonts
- python313Packages.rendercv-fonts.dist
- rendercv
- rendercv.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rendercv
- rendercv.dist

  :white_check_mark: 4 packages built:

- python312Packages.rendercv-fonts
- python312Packages.rendercv-fonts.dist
- python313Packages.rendercv-fonts
- python313Packages.rendercv-fonts.dist

---

Error logs: `x86_64-darwin`

rendercv
<pre>    PydanticSerializationUnexpectedValue(Expected `FontFamily` - serialized value may not be as expected [input_value={&#x27;body&#x27;: &#x27;New Computer Mo...: &#x27;New Computer Modern&#x27;}, input_type=dict])
    function=lambda v, h: h(v),

tests/schema/test_sample_generator.py: 14 warnings
  /nix/store/ssvjzlw45a8ksf5if340hhwiwj5v8yqi-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/main.py:519: UserWarning: Pydantic serializer warnings:
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://rendercv.com/&#x27;` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `list[plain_function[serialize_url]]` - serialized value may not be as expected [input_value=&#x27;https://rendercv.com/&#x27;, input_type=str])
    PydanticSerializationUnexpectedValue(Expected `ClassicTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `EngineeringclassicTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `EngineeringresumesTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `ModerncvTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `FontFamily` - serialized value may not be as expected [input_value={&#x27;body&#x27;: &#x27;New Computer Mo...: &#x27;New Computer Modern&#x27;}, input_type=dict])
    PydanticSerializationUnexpectedValue(Expected `FontFamily` - serialized value may not be as expected [input_value={&#x27;body&#x27;: &#x27;New Computer Mo...: &#x27;New Computer Modern&#x27;}, input_type=dict])
    return self.__pydantic_serializer__.to_json(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/cli/render_command/test_watcher.py::TestRunFunctionIfFileChanges::test_calls_function_when_file_changes - assert 1 &gt; 1
FAILED tests/cli/render_command/test_watcher.py::TestRunFunctionIfFileChanges::test_continues_running_after_function_raises_typer_exit - assert 1 &gt; 1
================= 2 failed, 861 passed, 260 warnings in 20.78s =================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rendercv
- rendercv.dist

  :white_check_mark: 4 packages built:

- python312Packages.rendercv-fonts
- python312Packages.rendercv-fonts.dist
- python313Packages.rendercv-fonts
- python313Packages.rendercv-fonts.dist

---

Error logs: `aarch64-darwin`

rendercv
<pre>    PydanticSerializationUnexpectedValue(Expected `FontFamily` - serialized value may not be as expected [input_value={&#x27;body&#x27;: &#x27;New Computer Mo...: &#x27;New Computer Modern&#x27;}, input_type=dict])
    function=lambda v, h: h(v),

tests/schema/test_sample_generator.py: 14 warnings
  /nix/store/psmg36k75b7w9br1gnfxg7crwkcicyir-python3.13-pydantic-2.11.7/lib/python3.13/site-packages/pydantic/main.py:519: UserWarning: Pydantic serializer warnings:
    PydanticSerializationUnexpectedValue(Expected `&lt;class &#x27;pydantic.networks.HttpUrl&#x27;&gt;` but got `&lt;class &#x27;str&#x27;&gt;` with value `&#x27;https://rendercv.com/&#x27;` - serialized value may not be as expected.)
    PydanticSerializationUnexpectedValue(Expected `list[plain_function[serialize_url]]` - serialized value may not be as expected [input_value=&#x27;https://rendercv.com/&#x27;, input_type=str])
    PydanticSerializationUnexpectedValue(Expected `ClassicTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `EngineeringclassicTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `EngineeringresumesTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `ModerncvTheme` - serialized value may not be as expected [input_value=Sb2novTheme(theme=&#x27;sb2nov...ocation_column=&#x27;DATE&#x27;))), input_type=Sb2novTheme])
    PydanticSerializationUnexpectedValue(Expected `FontFamily` - serialized value may not be as expected [input_value={&#x27;body&#x27;: &#x27;New Computer Mo...: &#x27;New Computer Modern&#x27;}, input_type=dict])
    PydanticSerializationUnexpectedValue(Expected `FontFamily` - serialized value may not be as expected [input_value={&#x27;body&#x27;: &#x27;New Computer Mo...: &#x27;New Computer Modern&#x27;}, input_type=dict])
    return self.__pydantic_serializer__.to_json(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/cli/render_command/test_watcher.py::TestRunFunctionIfFileChanges::test_calls_function_when_file_changes - assert 1 &gt; 1
FAILED tests/cli/render_command/test_watcher.py::TestRunFunctionIfFileChanges::test_continues_running_after_function_raises_typer_exit - assert 1 &gt; 1
================= 2 failed, 861 passed, 260 warnings in 5.40s ==================</pre>
