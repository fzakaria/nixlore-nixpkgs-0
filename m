From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy-utils: revert to existing version
Date: Tue, 06 Jan 2026 23:02:43 +0000
Message-ID: <470875.c3716668471@nixpkgs.nixlore.dev>
In-Reply-To: <470875@nixpkgs.nixlore.dev>
References: <470875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470875#issuecomment-3716668471
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #470875
- Attribute: `python3Packages.sqlalchemy-utils`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /tmp/nix-shell.0b38b0/.tmptX9K8N/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; python3Packages.sqlalchemy-utils.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/mg43fqk82175w4mzpmvijrc7w2manhjg-source.drv
building '/nix/store/mg43fqk82175w4mzpmvijrc7w2manhjg-source.drv'...
structuredAttrs is enabled

trying https://github.com/kvesteri/sqlalchemy-utils/archive/refs/tags/0.42.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 128950   0 128950   0     0 105866     0  --:--:--  0:00:01 --:--:-- 105866
unpacking source archive /build/download.tar.gz
/nix/store/fhydj00vkjlimvbzy52fj95v5zfkc197-source

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /tmp/nix-shell.0b38b0/.tmptX9K8N/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).python3Packages.sqlalchemy-utils'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
python3.13-sqlalchemy-utils> tests/functions/test_jsonb_sql.py ssssssss                               [  5%]
python3.13-sqlalchemy-utils> tests/functions/test_make_order_by_deterministic.py ssssssssss           [  6%]
python3.13-sqlalchemy-utils> tests/functions/test_merge_references.py sssss                           [  6%]
python3.13-sqlalchemy-utils> tests/functions/test_naturally_equivalent.py ..                          [  6%]
python3.13-sqlalchemy-utils> tests/functions/test_non_indexed_foreign_keys.py s                       [  6%]
python3.13-sqlalchemy-utils> tests/functions/test_quote.py ss                                         [  6%]
python3.13-sqlalchemy-utils> tests/functions/test_render.py sssss                                     [  6%]
python3.13-sqlalchemy-utils> tests/functions/test_table_name.py ...                                   [  7%]
python3.13-sqlalchemy-utils> tests/generic_relationship/test_abstract_base_class.py .ssssss           [  7%]
python3.13-sqlalchemy-utils> tests/generic_relationship/test_column_aliases.py .ssssss                [  7%]
python3.13-sqlalchemy-utils> tests/generic_relationship/test_composite_keys.py .ssssss                [  7%]
python3.13-sqlalchemy-utils> tests/generic_relationship/test_hybrid_properties.py s                   [  7%]
python3.13-sqlalchemy-utils> tests/generic_relationship/test_single_table_inheritance.py .sssssss     [  8%]
python3.13-sqlalchemy-utils> tests/observes/test_column_property.py ssss                              [  8%]
python3.13-sqlalchemy-utils> tests/observes/test_dynamic_relationship.py ss                           [  8%]
python3.13-sqlalchemy-utils> tests/observes/test_m2m_m2m_m2m.py sssss                                 [  8%]
python3.13-sqlalchemy-utils> tests/observes/test_o2m_o2m_o2m.py sssss                                 [  8%]
python3.13-sqlalchemy-utils> tests/observes/test_o2m_o2o_o2m.py sssss                                 [  8%]
python3.13-sqlalchemy-utils> tests/observes/test_o2o_o2o.py s                                         [  8%]
python3.13-sqlalchemy-utils> tests/observes/test_o2o_o2o_o2o.py sss                                   [  9%]
python3.13-sqlalchemy-utils> tests/primitives/test_country.py .......................                 [  9%]
python3.13-sqlalchemy-utils> tests/primitives/test_currency.py .............                          [ 10%]
python3.13-sqlalchemy-utils> tests/primitives/test_ltree.py ......................................... [ 11%]
python3.13-sqlalchemy-utils> .......................                                                  [ 12%]
python3.13-sqlalchemy-utils> tests/primitives/test_weekdays.py ...................................... [ 14%]
python3.13-sqlalchemy-utils>                                                                          [ 14%]
python3.13-sqlalchemy-utils> tests/relationships/test_chained_join.py sssssssss                       [ 14%]
python3.13-sqlalchemy-utils> tests/relationships/test_select_correlated_expression.py sssssssssss     [ 14%]
python3.13-sqlalchemy-utils> tests/test_asserts.py sssssssssssssssss                                  [ 15%]
python3.13-sqlalchemy-utils> tests/test_auto_delete_orphans.py ss.                                    [ 15%]
python3.13-sqlalchemy-utils> tests/test_case_insensitive_comparator.py sss.                           [ 15%]
python3.13-sqlalchemy-utils> tests/test_expressions.py .....                                          [ 16%]
python3.13-sqlalchemy-utils> tests/test_instant_defaults_listener.py ....                             [ 16%]
python3.13-sqlalchemy-utils> tests/test_instrumented_list.py ..                                       [ 16%]
python3.13-sqlalchemy-utils> tests/test_models.py ss..s                                               [ 16%]
python3.13-sqlalchemy-utils> tests/test_path.py ............................                          [ 17%]
python3.13-sqlalchemy-utils> tests/test_proxy_dict.py s.ssss.s                                        [ 17%]
python3.13-sqlalchemy-utils> tests/test_query_chain.py sssssssss                                      [ 18%]
python3.13-sqlalchemy-utils> tests/test_translation_hybrid.py sssssssssssss                           [ 18%]
python3.13-sqlalchemy-utils> tests/test_views.py ssssssssssssss                                       [ 19%]
python3.13-sqlalchemy-utils> tests/types/encrypted/test_padding.py ....                               [ 19%]
python3.13-sqlalchemy-utils> tests/types/test_arrow.py s.sssss                                        [ 19%]
python3.13-sqlalchemy-utils> tests/types/test_choice.py ....ss..s.ssss..s                             [ 20%]
python3.13-sqlalchemy-utils> tests/types/test_color.py ss.ss                                          [ 20%]
python3.13-sqlalchemy-utils> tests/types/test_composite.py sssssssssssssss                            [ 20%]
python3.13-sqlalchemy-utils> tests/types/test_country.py s.ss                                         [ 21%]
python3.13-sqlalchemy-utils> tests/types/test_currency.py s.ss                                        [ 21%]
python3.13-sqlalchemy-utils> tests/types/test_date_range.py ssssssssssss                              [ 21%]
python3.13-sqlalchemy-utils> tests/types/test_datetime_range.py sssssssssss                           [ 22%]
python3.13-sqlalchemy-utils> tests/types/test_email.py ssss                                           [ 22%]
python3.13-sqlalchemy-utils> tests/types/test_encrypted.py ssssssssssssssssssssssssssssssssssssssssss [ 23%]
python3.13-sqlalchemy-utils> sssssssssssssssssssssss............sssssssssssss                         [ 25%]
python3.13-sqlalchemy-utils> tests/types/test_enriched_date_pendulum.py s..sss                        [ 25%]
python3.13-sqlalchemy-utils> tests/types/test_enriched_datetime_arrow.py s.sssss                      [ 26%]
python3.13-sqlalchemy-utils> tests/types/test_enriched_datetime_pendulum.py s.ssss                    [ 26%]
python3.13-sqlalchemy-utils> tests/types/test_int_range.py ssssssssssssssssssssssssssssssssssssssssss [ 27%]
python3.13-sqlalchemy-utils> sssssssssssssss                                                          [ 28%]
python3.13-sqlalchemy-utils> tests/types/test_ip_address.py ss                                        [ 28%]
python3.13-sqlalchemy-utils> tests/types/test_json.py ssssssssss                                      [ 28%]
python3.13-sqlalchemy-utils> tests/types/test_locale.py ss...ss                                       [ 29%]
python3.13-sqlalchemy-utils> tests/types/test_ltree.py ssss                                           [ 29%]
python3.13-sqlalchemy-utils> tests/types/test_numeric_range.py ssssssssssssssssss                     [ 29%]
python3.13-sqlalchemy-utils> tests/types/test_password.py .....s....ss.s....s                         [ 30%]
python3.13-sqlalchemy-utils> tests/types/test_phonenumber.py ...........s....ssss.s.ss                [ 31%]
python3.13-sqlalchemy-utils> tests/types/test_scalar_list.py sssss                                    [ 31%]
python3.13-sqlalchemy-utils> tests/types/test_timezone.py ss......................................... [ 33%]
python3.13-sqlalchemy-utils> ........................................................................ [ 36%]
python3.13-sqlalchemy-utils> ........................................................................ [ 38%]
python3.13-sqlalchemy-utils> ........................................................................ [ 41%]
python3.13-sqlalchemy-utils> ........................................................................ [ 44%]
python3.13-sqlalchemy-utils> ........................................................................ [ 46%]
python3.13-sqlalchemy-utils> ........................................................................ [ 49%]
python3.13-sqlalchemy-utils> ........................................................................ [ 52%]
python3.13-sqlalchemy-utils> ........................................................................ [ 54%]
python3.13-sqlalchemy-utils> ........................................................................ [ 57%]
python3.13-sqlalchemy-utils> ........................................................................ [ 60%]
python3.13-sqlalchemy-utils> ........................................................................ [ 62%]
python3.13-sqlalchemy-utils> ........................................................................ [ 65%]
python3.13-sqlalchemy-utils> ........................................................................ [ 68%]
python3.13-sqlalchemy-utils> ........................................................................ [ 71%]
python3.13-sqlalchemy-utils> ........................................................................ [ 73%]
python3.13-sqlalchemy-utils> ........................................................................ [ 76%]
python3.13-sqlalchemy-utils> ........................................................................ [ 79%]
python3.13-sqlalchemy-utils> ........................................................................ [ 81%]
python3.13-sqlalchemy-utils> ........................................................................ [ 84%]
python3.13-sqlalchemy-utils> ........................................................................ [ 87%]
python3.13-sqlalchemy-utils> ........................................................................ [ 89%]
python3.13-sqlalchemy-utils> ........................................................................ [ 92%]
python3.13-sqlalchemy-utils> ........................................................................ [ 95%]
python3.13-sqlalchemy-utils> ........................................................................ [ 97%]
python3.13-sqlalchemy-utils> ................................                                         [ 99%]
python3.13-sqlalchemy-utils> tests/types/test_tsvector.py sssssss                                     [ 99%]
python3.13-sqlalchemy-utils> tests/types/test_url.py s.s                                              [ 99%]
python3.13-sqlalchemy-utils> tests/types/test_uuid.py .s.s.                                           [ 99%]
python3.13-sqlalchemy-utils> tests/types/test_weekdays.py sssssssss                                   [100%]
python3.13-sqlalchemy-utils>
python3.13-sqlalchemy-utils> =============== 2157 passed, 522 skipped, 11 deselected in 2.58s ===============
python3.13-sqlalchemy-utils> Finished executing pytestCheckPhase
python3.13-sqlalchemy-utils> Running phase: pytestcachePhase
python3.13-sqlalchemy-utils> Running phase: pytestRemoveBytecodePhase
```
